This repository contains the Hugo source for my blog. `make generate` builds the site; `make preview` serves it locally.

## Theme and generated site

The theme is a separate Git checkout in `themes/hugo-theme-pure`. Hugo combines the site's content and `config.yml` with the theme's layouts and assets. Layouts are the templates in `themes/hugo-theme-pure/layouts`; for example, `layouts/partials/script.html` loads JavaScript from the theme's `assets/js` directory, minifies it, and fingerprints it. Hugo writes the rendered pages and processed assets to `public/`.

`public/` is ignored by this source repository and is itself a separate Git repository: the published site checkout at `yantonov/yantonov.github.io`. `make install` clones that repository if it is not already present. Generated output changes belong to the `public` repository; source changes to layouts, content, configuration, or build scripts belong here. Fingerprinted asset filenames include a content hash, so a change in Hugo's minifier can produce a new filename even when the source asset did not change.

Links:  
1. [hugo](https://gohugo.io/) - static side generator  
2. [pure theme](https://github.com/xiaoheiAh/hugo-theme-pure)  
3. [fork](https://github.com/yantonov/hugo-theme-pure) now, fork is used for original theme (2)  


