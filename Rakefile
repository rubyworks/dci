require 'rake/clean'
CLOBBER.include 'pkg'

require 'bundler/gem_helper'

# Bundler tags releases as v1.2.3, but DCI's tags have always been
# plain version numbers, so keep it that way.
class Bundler::GemHelper
  def version_tag
    version.to_s
  end
end

Bundler::GemHelper.install_tasks

desc 'run the QED demonstrations'
task 'demo' do
  sh 'qed -Ilib demo'
end

task 'test' => 'demo'

task 'default' => 'demo'
