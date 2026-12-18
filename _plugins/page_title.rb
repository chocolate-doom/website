
# This performs transformations between the following things:
#
# * Filename: This is the name of the Markdown file with its ".md" extension.
# * Page name: This is essentially the filename with ".md" stripped.
# * Title: This is the "human readable name" - what is shown at the very top of
#   the page as the main heading. Underscores are replaced by spaces.

module CustomFilters
    def filename_to_page_name(input)
        input.sub(/.*\//, "").sub(/\.md$/, "")
    end

    def title_to_page_name(input)
        input.gsub(" ", "_").gsub("/", "__")
    end

    def page_name_to_title(input)
        # Don't transform filenames.
        if input =~ /^File:/
            input
        else
            input.gsub("__", "/").gsub("_", " ")
        end
    end
end

# PageTitleGenerator sets the title property on every page, based on the
# filename. This is needed for the jekyll-client-search plugin, which won't
# index pages unless the title is set.
class PageTitleGenerator < Jekyll::Generator
    include CustomFilters
    safe true
    priority :high

    def generate(site)
        site.pages.each do |page|
            # We don't include File: pages, to avoid cluttering search results.
            if page.name !~ /^File:/
                page_name = filename_to_page_name(page.name)
                page.data["title"] = page_name_to_title(page_name)
            end
        end
    end
end

Liquid::Template.register_filter(CustomFilters)

# vim: expandtab ts=8 sw=4 sts=4
