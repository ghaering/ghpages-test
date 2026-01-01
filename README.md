# Gerhard Häring's Blog

Personal blog built with Hugo and the PaperMod theme.

## Development

Start the development server with Docker:

```bash
UID=$(id -u) GID=$(id -g) docker-compose up
```

The site will be available at http://localhost:1313

## Create a New Post

```bash
docker run --rm -v $(pwd):/src --user $(id -u):$(id -g) klakegg/hugo:latest new posts/my-post-title.md
```

Then edit the file in `content/posts/` and set `draft: false` when ready to publish.

## Build for Production

```bash
docker run --rm -v $(pwd):/src --user $(id -u):$(id -g) klakegg/hugo:latest
```

The built site will be in the `public/` directory.

## Fix Permissions

If you encounter permission issues with files created by Docker, run:

```bash
./fix-permissions.sh
```
