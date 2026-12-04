# 101 AI Education Ideas

An interactive showcase of creative and innovative ways to use AI in education. This project features 101 ideas contributed by educators from around the world, designed to inspire new pedagogical approaches and experiments.

Users can browse through the collection, search for specific topics, and filter ideas by category or educational context to find inspiration for their own teaching practices.

## Publishing

The site is live at <https://pages.nanzhang.me/ai-edu-ideas/>. GitHub Pages was switched off on 4 December 2026, so pushing to this repo no longer updates the website.

To publish your changes, run this from the repo folder:

```bash
./publish.sh
```

- It needs the `deploy-page` skill installed at `~/.claude/skills/deploy-page`, and either runs on the Mac mini that hosts the pages or can reach it over SSH.
- Only the files listed in `publish.sh` go online. Add any new website file there.
- It version-stamps the `app.js` and `style.css` links so cached old copies are not used.
