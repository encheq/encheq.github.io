#!/bin/sh
# Serve the site locally with live rebuild on file changes.
cd "$(dirname "$0")"
exec bundle exec ruby bin/jekyll-with-compat.rb serve --livereload
