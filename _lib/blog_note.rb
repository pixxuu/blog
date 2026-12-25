# frozen_string_literal: true

require "cgi"
require "date"
require "digest"
require "uri"
require "yaml"

# Obsidian owns the original note and attachments. Render a separate copy for Jekyll.
class BlogNote
  attr_reader :title, :slug, :images, :missing

  WIKI = /!\[\[([^\]\n|]+)(?:\|([^\]\n]*))?\]\]/
  MARKDOWN = /!\[([^\]\n]*)\]\(([^)\n]+)\)/
  EMBED = Regexp.union(WIKI, MARKDOWN)

  def initialize(path)
    @folder = File.join(File.dirname(path), "images")
    @body = File.read(path, encoding: "bom|utf-8").gsub("\r\n", "\n")
    filename = File.basename(path, ".md")
    properties = {}
    if (header = @body.match(/\A---[ \t]*\n(.*?)^---[ \t]*(?:\n|\z)/m))
      properties = YAML.safe_load(header[1], permitted_classes: [Date, Time]) || {}
      raise ArgumentError, "Expected note properties in the opening block" unless properties.is_a?(Hash)
      @body = header.post_match
    end
    @title = properties.fetch("title", "").to_s.strip
    @title = filename if @title.empty?
    @slug = Jekyll::Utils.slugify(filename)
    @slug = Digest::SHA256.hexdigest(filename)[0, 12] if @slug.empty?
  end

  def render(image_base)
    @images = {}
    @missing = []
    fence = nil
    @body.lines.map do |line|
      if fence
        fence = nil if line.match?(/^ {0,3}#{fence}[ \t]*$/)
        next line
      elsif (start = line.match(/^ {0,3}(\x60{3,}|~{3,})/))
        fence = /#{start[1][0]}{#{start[1].length},}/
        next line
      end
      next line if line.start_with?("    ", "\t")

      pair = line.strip.match?(/\A#{EMBED}[ \t]*#{EMBED}\z/)
      converted = line.gsub(/(\x60+).*?\1|#{EMBED}/) do |embed|
        if (wiki = WIKI.match(embed)) && embed.start_with?("!")
          image(wiki[1], wiki[2], image_base)
        elsif (md = MARKDOWN.match(embed)) && embed.start_with?("!") && !md[2].match?(%r{\A(?:https?:|/|data:)})
          image(URI::DEFAULT_PARSER.unescape(md[2]), md[1], image_base)
        else
          embed
        end
      end
      pair ? "\n#{converted.strip}\n{: .image-row }\n\n" : converted
    end.join
  end

  private

  def image(target, alt, base)
    name = target.strip.sub(%r{\A(?:\./)?(?:_drafts/)?images/}, "")
    source = File.join(@folder, name)
    unless name.match?(/\A[^\/\\]+\.(?:png|jpe?g|gif|webp|avif|svg)\z/i) &&
           File.file?(source) && !File.symlink?(source) && !File.symlink?(@folder)
      @missing << target
      return "[Missing image: #{CGI.escapeHTML(target)}]"
    end

    # Identical files share an asset, even when pasted under different names.
    file = Digest::SHA256.file(source).hexdigest[0, 20] + File.extname(name).downcase
    @images[file] = source
    alt = "" if alt.to_s.match?(/\A\d+(?:x\d+)?\z/)
    %(<img src="#{base}/#{file}" alt="#{CGI.escapeHTML(alt.to_s)}" loading="lazy" />)
  end
end
