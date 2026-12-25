# the cake is a lie

1. **Write** a note in `_drafts`. The filename supplies the title. Paste photos
   normally. Put two Markdown images on the same line for a pair, or leave a
   blank line between them to stack them. Pairs also stack on small screens.
2. **Preview** with `bundle exec jekyll serve --drafts` at
   [localhost:4000/blog/](http://127.0.0.1:4000/blog/).
3. **Publish** from this folder with `./publish "My first post"`. This moves
   `_drafts/My first post.md` to `_posts` with today's date, commits the note
   and the images it uses, and pushes to [GitHub Pages](https://pixxuu.github.io/blog/).
   Edit the same file in `_posts` for later revisions.

Drafts, new images and vault settings are ignored by Git. Anything committed
to this repository is public.

On a new Mac, run `bundle install` and open this folder as an Obsidian vault.
Under **Files and links** set new notes to `_drafts`, attachments to `images`,
link format to **Relative path to file**, and **Use Wikilinks** off.
