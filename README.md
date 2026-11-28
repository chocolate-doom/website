This is the source code to the [Chocolate Doom website](https://www.chocolate-doom.org/). Any changes you make here will be automatically published to the website, which is hosted on Github Pages.

Pages are written in [Markdown](https://en.wikipedia.org/wiki/Markdown), with [Jekyll](https://en.wikipedia.org/wiki/Jekyll_(software)) used to add some additional functionality (see below). For a `.md` file to be published as a page, it must have front matter (a section beginning and ending with `---`) at the top of the file. Files without such a section are ignored. This file (README) is such an example.

Various Jekyll plugins add extended functionality that reproduces some of MediaWiki's behavior. See the [Jekyll formatting](/Jekyll_formatting.md) page for more information.

## Testing local changes

If you're making a change to the website you may want to test your changes locally. To do this, you'll need Ruby and Bundler installed. On a Debian system:
```
apt install ruby ruby-bundler ruby-rubygems
```
Then to install depdendencies:
```
bundle install
```
And to run a local server:
```
bundle exec jekyll s
```
Look for the line that begins "Server address" that tells you the port number that the local server is running on. It'll usually be at [localhost:4000](http://localhost:4000/).

One problem you may find is that thumbnail images don't appear in pages correctly. To fix this, run `.github/dummy_thumbnails.sh` in your Git workspace to generate dummy thumbnail links.
