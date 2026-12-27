require "test_helper"
class SmogonDataServiceTest < ActiveSupport::TestCase
  test "fetch_formats includes bo3 and non-bo3 VGC JSON datasets" do
    html = <<~HTML
      <html>
        <body>
          <a href="gen9vgc2026bo3-0.json">gen9vgc2026bo3-0.json</a>
          <a href="gen9vgc2026-0.json">gen9vgc2026-0.json</a>
          <a href="gen9ou-0.json">gen9ou-0.json</a>
          <a href="readme.txt">readme.txt</a>
        </body>
      </html>
    HTML
    doc = Nokogiri::HTML(html)
    formats = SmogonDataService.vgc_json_formats(doc)

    assert_includes formats, "gen9vgc2026bo3-0.json"
    assert_includes formats, "gen9vgc2026-0.json"
    assert_not_includes formats, "gen9ou-0.json"
    assert_not_includes formats, "readme.txt"
  end

  test "fetch_formats returns an empty array without a month" do
    assert_empty SmogonDataService.fetch_formats(nil)
  end
end
