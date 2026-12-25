# the cake is a lie

Open this folder as an Obsidian vault. In **Settings → Files and links**, choose
`_drafts` for new notes and `_drafts/images` for attachments. Both folders and
the vault settings stay local. Git does not back them up.

## Write and preview

1. Create a note named `My first post` in `_drafts`. The filename becomes the
   title unless you set a `title` property. Start with the first paragraph.
2. Paste or drag photos into the note. For two photos side by side, put their
   embeds on one line. They stack on narrow screens. A blank line between
   photos keeps them stacked at every size.

   ```markdown
   ![[morning.jpg|Sunrise]] ![[evening.jpg|Sunset]]
   ```

3. From the blog folder, run `bundle exec jekyll serve` if the server isn't running.
   Open [local drafts](http://127.0.0.1:4000/blog/drafts/) and refresh after saving.
   The [homepage](http://127.0.0.1:4000/blog/) lists prepared posts only.

## Prepare one post

Run `bin/prepare "My first post"` in the blog folder. This creates a dated
Markdown file under `_posts` and copies only its referenced local images to
`assets/images`. Review the result on the local homepage. The original note
stays in Obsidian. To revise the prepared post, edit its copy in `_posts`.

## Push to the private repository

For a single prepared post, check that the staged list contains only the
files you want to share, then commit and push.

```sh
git add _posts/ assets/
git diff --cached --name-only
git commit -m "Add my first post"
git push
```

When GitHub Pages is enabled for the repository, pushing to `main` updates the
public site. For a local build without draft previews, run `bundle exec jekyll build`.
Never upload the development server's `_site` directory.
