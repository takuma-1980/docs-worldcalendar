# frozen_string_literal: true

require "date"

module WorldCalendar
  class SitePolicy < Jekyll::Generator
    safe false
    priority :lowest

    KOREAN_LEGAL_ROUTES = {
      "privacy-policy/ko" => "개인정보 처리방침",
      "terms-of-use/ko" => "이용약관",
      "ko/contact" => "문의 및 개인정보 권리 안내"
    }.freeze

    def generate(site)
      legal_preview = site.config["korean_legal_preview"] == true
      if legal_preview && ENV["JEKYLL_ENV"] != "development"
        raise Jekyll::Errors::FatalException, "Korean legal documents are not approved for production"
      end
      if site.pages.any? { |page| KOREAN_LEGAL_ROUTES.key?(page.url.delete_prefix("/").delete_suffix("/")) }
        raise Jekyll::Errors::FatalException, "Korean legal documents are only available through the local preview"
      end
      add_korean_legal_preview(site) if legal_preview
      %w[calendars news].each do |name|
        site.collections.fetch(name).docs.each do |doc|
          %w[title description language publishedAt updatedAt draft translationKey permalink].each do |key|
            fail_build(doc, "missing #{key}") unless doc.data.key?(key)
          end
          %w[title description language translationKey permalink].each do |key|
            fail_build(doc, "#{key} must be a non-empty string") unless doc.data[key].is_a?(String) && !doc.data[key].strip.empty?
          end
          fail_build(doc, "invalid language") unless %w[ja en ko].include?(doc.data["language"])
          fail_build(doc, "draft must be a boolean") unless [true, false].include?(doc.data["draft"])
          %w[publishedAt updatedAt].each do |key|
            begin
              Date.iso8601(doc.data[key].to_s)
            rescue ArgumentError
              fail_build(doc, "#{key} must be YYYY-MM-DD")
            end
          end
          fail_build(doc, "updatedAt precedes publishedAt") if doc.data["updatedAt"].to_s < doc.data["publishedAt"].to_s
        end
        site.collections.fetch(name).docs.reject! { |doc| doc.data["draft"] }
      end

      pages = site.pages.select { |p| p.ext == ".html" || p.ext == ".md" } + site.collections.values.flat_map(&:docs)
      # Defense in depth if the exclude list is overridden accidentally.
      korean_help = pages.select { |p| p.url.start_with?("/helps/ko/") }
      if korean_help.any? && !(ENV["JEKYLL_ENV"] == "development" && site.config["korean_help_preview"] == true)
        fail_build(korean_help.first, "Korean help is not approved; use the local preview script")
      end
      pages.each do |page|
        data = page.data
        data["lang"] = data["language"] || data["lang"] || "ja"
        # PageDrop#dir is Jekyll's source directory, not HTML text direction.
        data["text_direction"] = data.fetch("dir", "ltr")
        data["translationKey"] ||= page.url.sub(%r{\A/((en|ko)/)?}, "").sub(%r{/(ja|en|ko)/}, "/")
        data["translationKey"] = "home" if ["/", "/en/"].include?(page.url)
        data["description"] ||= "#{data['title']}. WorldCalendar 사용 방법을 안내합니다." if data["lang"] == "ko"
        data["description"] ||= data["lang"] == "ja" ? "#{data['title']}。WorldCalendarの使い方・対応する暦・利用条件をご案内します。" : "#{data['title']}. Learn about WorldCalendar, its calendars, features and usage conditions."
        data["canonical_path"] ||= page.url
        if page.url == "/privacy-policy/"
          data["canonical_path"] = "/privacy-policy/ja/"
          data["noindex"] = true
        end
        if page.url.start_with?("/disclaimer/")
          data["canonical_path"] = "/terms-of-use/#{data['lang']}/"
          data["noindex"] = true
        end
      end
      public_pages = pages.reject { |p| p.data["noindex"] || p.data["sitemap"] == false }
      public_pages.group_by { |p| p.data["translationKey"] }.each_value do |group|
        fail_build(group.first, "duplicate language for translationKey") if group.map { |p| p.data["lang"] }.uniq.length != group.length
        alternates = group.map { |p| { "lang" => p.data["lang"], "url" => p.url } }
        group.each { |p| p.data["alternates"] = alternates }
      end
      site.data["public_pages"] = public_pages.sort_by(&:url)
    end

    def add_korean_legal_preview(site)
      drafts = File.join(site.source, "docs/privacy-policy/korea-phase3/drafts")
      routes = KOREAN_LEGAL_ROUTES.map { |path, title| %(<a href="/#{path}/">#{title}</a>) }.join(" · ")
      KOREAN_LEGAL_ROUTES.each do |path, title|
        contact = path == "ko/contact"
        filename = contact ? "index.html" : "index.md"
        source = File.read(File.join(drafts, path, filename))
        body = if contact
          source[/<main>\s*(.*?)\s*<\/main>/m, 1]
        else
          source.split(/^---\s*$\n/, 3).fetch(2)
        end
        raise Jekyll::Errors::FatalException, "Missing Korean candidate body: #{path}" if body.to_s.strip.empty?

        links = if contact
          %(<a href="/contact/" lang="ja">日本語</a> · <a href="/en/contact/" lang="en">English</a>)
        else
          parent = path.delete_suffix("/ko")
          %(<a href="/#{parent}/ja/" lang="ja">日本語</a> · <a href="/#{parent}/en/" lang="en">English</a>)
        end
        page = Jekyll::PageWithoutAFile.new(site, site.source, path, filename)
        page.data.merge!(
          "layout" => "default", "title" => title, "lang" => "ko",
          "noindex" => true, "sitemap" => false, "permalink" => "/#{path}/"
        )
        stylesheet = contact ? %(<link rel="stylesheet" href="/assets/inquiry-consent.css">\n) : ""
        page.content = <<~BODY
          #{stylesheet}<aside aria-label="검토용 문서">
          <p>비공개 검토용 공개 후보 · 시행일 미정</p>
          <nav aria-label="한국어 검토 문서">#{routes}</nav>
          <p>공개된 다른 언어 문서: #{links}</p>
          </aside>

          #{body}
        BODY
        site.pages << page
      end
    end

    def fail_build(doc, message)
      raise Jekyll::Errors::FatalException, "#{doc.path}: #{message}"
    end
  end
end
