module Jekyll

class IdentifyThumbs < Generator
    safe true
    priority :normal

    def generate(site)
        thumbs = {}
        site.static_files.each do |f|
            path = f.relative_path
            if path.start_with? "/thumbs/"
                thumbs[path] = f
            end
        end
        site.data[:thumbs] = thumbs
        if thumbs.size == 0
            puts
            puts "WARNING: No thumbnail files found; running without thumbnails."
            puts "This is fine for dev; for prod you should run make_thumbnails.sh first."
            puts
        end

        # Monkey-patch these into the site so other plugins can use them.
        def site.thumbnail_path(filename)
            thumb_path = "/thumbs/" + filename
            # If the thumbnail file exists we use it. If it doesn't exist, it
            # may be because we're running a dev instance or because we didn't
            # generate a thumbnail for this file (eg. if it's a small image).
            # Either way we just link the original (un-thumbnailed) image file.
            if data[:thumbs].has_key? thumb_path
                thumb_path
            else
                "/images/" + filename
            end
        end
        def site.thumbnail_icon_path(filename)
            icon_path = "/thumbs/icons/" + filename
            if data[:thumbs].has_key? icon_path
                icon_path
            else
                "/images/" + filename
            end
        end
    end
end

class ThumbnailPath < Liquid::Tag
    def initialize(tag_name, markup, tokens)
        super
        @markup = markup.strip
    end

    def render(context)
        context.registers[:site].thumbnail_path(context[@markup])
    end
end

class ThumbnailIconPath < Liquid::Tag
    def initialize(tag_name, markup, tokens)
        super
        @markup = markup.strip
    end

    def render(context)
        context.registers[:site].thumbnail_icon_path(context[@markup])
    end
end

end

Liquid::Template.register_tag("thumbnail_path", Jekyll::ThumbnailPath)
Liquid::Template.register_tag("thumbnail_icon_path", Jekyll::ThumbnailIconPath)

# vim: expandtab ts=8 sw=4 sts=4
