# frozen_string_literal: true

require_relative "../_lib/blog_note"

# Only the local development server has a drafts index. No draft enters site.posts
# or the feed, and a normal Jekyll build never reads the vault.
class DraftPreview < Jekyll::Generator
  class Image < Jekyll::StaticFile
    def initialize(site, source, name)
      super(site, File.dirname(source), "drafts/images", name)
      @path = source
    end
  end

  def generate(site)
    return unless site.config["serving"] && Jekyll.env == "development"
    return unless %w[127.0.0.1 localhost ::1].include?(site.config["host"])

    images = {}
    notes = []
    Dir.glob("*.md", base: site.in_source_dir("_drafts")).each do |name|
      path = site.in_source_dir("_drafts", name)
      next if File.symlink?(path) || !File.file?(path)

      begin
        note = BlogNote.new(path)
        page = Jekyll::PageWithoutAFile.new(site, site.source, "drafts/#{note.slug}", "index.md")
        page.content = note.render("#{site.baseurl}/drafts/images")
        page.data.merge!("title" => note.title, "layout" => "post", "date" => File.mtime(path),
                         "render_with_liquid" => false)
        images.merge!(note.images)
        notes << page
      rescue Psych::Exception, ArgumentError => e
        Jekyll.logger.warn "Skipping draft #{name}:", e.message
      end
    end

    images.each { |name, source| site.static_files << Image.new(site, source, name) }
    index = Jekyll::PageWithoutAFile.new(site, site.source, "drafts", "index.html")
    index.content = ""
    index.data.merge!("layout" => "home", "title" => "Drafts",
                      "drafts" => notes.sort_by { |page| page.data["date"] }.reverse.map(&:to_liquid))
    site.pages.concat(notes)
    site.pages << index
  end
end
