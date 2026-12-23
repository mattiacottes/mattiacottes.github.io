# Tag, category and year archives only repeat links to other pages, and front matter defaults
# from _config.yml do not reach them. Keep them out of search results and out of the sitemap.
module Jekyll
  class NoindexArchives < Generator
    safe true
    priority :low # after jekyll-archives-v2, before jekyll-sitemap (:lowest)

    def generate(site)
      site.pages.each do |page|
        next unless page.class.name.start_with?('Jekyll::Archives')

        page.data['noindex'] = true
        page.data['sitemap'] = false
      end
    end
  end
end
