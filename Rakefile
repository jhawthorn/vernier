# frozen_string_literal: true

require "bundler/gem_tasks"
require "rake/testtask"

Rake::TestTask.new(:test) do |t|
  t.libs << "test"
  t.libs << "lib"
  t.test_files = FileList["test/**/test_*.rb"]
  t.deps << :compile
end

task :console => :compile do
  sh "irb -r vernier"
end

desc "Build the static site for vernier.prof in pkg/vernier.prof"
task :build_viewer do
  require "tmpdir"

  revision = "047ad2a88c57474eff3dfdc01b664b8aa3974f57"
  Dir.mktmpdir do |dir|
    sh "git", "clone", "--depth=1", "--revision=#{revision}", "https://github.com/tenderlove/profiler.git", dir
    sh "yarn", "--cwd", dir, "install", "--frozen-lockfile"
    sh "yarn", "--cwd", dir, "build-prod"

    dist = File.join(dir, "dist")
    abort "Viewer build failed" unless File.file?(File.join(dist, "index.html"))

    mkdir_p "pkg"
    rm_rf "pkg/vernier.prof"
    mv dist, "pkg/vernier.prof"
  end
end

require "rake/extensiontask"

task build: :compile

Rake::ExtensionTask.new("vernier") do |ext|
  ext.lib_dir = "lib/vernier"
end

task default: %i[clobber compile test]
