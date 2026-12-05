# frozen_string_literal: true

require "open3"
require "rbconfig"
require "tmpdir"
require "yaml"

repo = File.expand_path("..", __dir__)
abort "Usage: bundle exec ruby scripts/preview_korean_legal.rb [new directory under the system temp directory]" if ARGV.size > 1

Dir.mktmpdir("worldcalendar-ko-legal-") do |tmp|
  output = ARGV.empty? ? File.join(tmp, "site") : File.expand_path(ARGV.first)
  parent = File.realpath(File.dirname(output))
  temp_roots = [Dir.tmpdir, "/tmp"].map { |path| File.realpath(path) }
  inside_temp = temp_roots.any? { |root| parent == root || parent.start_with?(root + "/") }
  unless inside_temp && !File.exist?(output) && !File.symlink?(output)
    abort "Choose a new output directory under the system temp directory"
  end
  config = YAML.load_file(File.join(repo, "_config.yml"))
  config["exclude"] -= ["helps/ko"]
  config["korean_help_preview"] = true
  config["korean_legal_preview"] = true
  config_path = File.join(tmp, "config.yml")
  File.write(config_path, config.to_yaml)
  command = [RbConfig.ruby, Gem.bin_path("jekyll", "jekyll"), "build", "--config", config_path,
             "--destination", output, "--trace"]

  abort "Preview build failed" unless system({"JEKYLL_ENV" => "development"}, *command, chdir: repo)
  [
    ["python3", "scripts/check_site.py", output],
    ["python3", "scripts/check_contracts.py", output, "--korean-preview"],
    ["node", "--test", "tests/korean-drafts.test.cjs"]
  ].each do |check|
    abort "Preview verification failed" unless system({"KOREAN_LEGAL_PREVIEW" => output}, *check, chdir: repo)
  end

  out, err, status = Open3.capture3({"JEKYLL_ENV" => "production"}, *command, chdir: repo)
  abort "Production gate failed:\n#{out}\n#{err}" if status.success? || !(out + err).include?("Korean legal documents are not approved")

  puts ARGV.empty? ? "Korean legal preview verified in temporary storage." : "Korean legal preview: #{output}"
end
