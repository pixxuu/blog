# In local preview, show the working note in place of its published copy.
Jekyll::Hooks.register :site, :post_read do |site|
  next unless site.show_drafts

  posts = site.posts.docs
  drafts = posts.select(&:draft?).to_h { |draft| [draft.basename, draft] }
  posts.delete_if do |post|
    next false if post.draft?
    draft = drafts[post.basename.sub(/\A\d{4}-\d{2}-\d{2}-/, "")]
    next false unless draft

    draft.data["date"] = post.date
    true
  end
  posts.sort!
end
