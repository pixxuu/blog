# the cake is a lie

1. **Write** a note in `_drafts`. The filename supplies the title. Paste photos
   normally. Put two Markdown images on the same line for a pair, or leave a
   blank line between them to stack them. Pairs also stack on small screens.
2. **Preview** with `bundle exec jekyll serve --drafts --livereload` at
   [localhost:4000/blog/](http://127.0.0.1:4000/blog/). Your draft appears
   in place of the published version.
3. **Publish or update** with `./publish "My first post"`. Keep editing
   `_drafts/My first post.md` in Obsidian and run the same command when ready.
   It copies the note to `_posts` and pushes it with its linked images.
   Keep the filename the same to preserve the original date and URL.
   [Check deployment](https://github.com/pixxuu/blog/actions) if the
   [live blog](https://pixxuu.github.io/blog/) hasn't updated yet.

Drafts, new images and vault settings are ignored by Git. Anything committed
to this repository is public.

Deployment uses `.github/workflows/pages.yml` to build with the locked Jekyll
dependencies and publish to GitHub Pages on every push to `main`. The Pages
source in repository settings must be **GitHub Actions**. To retry without
an empty commit, run the **Deploy blog** workflow from the Actions tab.

On a new Mac, run `bundle install` and open this folder as an Obsidian vault.
Under **Files and links** set new notes to `_drafts`, attachments to `images`,
link format to **Relative path to file**, and **Use Wikilinks** off.
