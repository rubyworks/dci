require_relative 'lib/dci/version'

Gem::Specification.new do |s|
  s.name        = 'dci'
  s.version     = DCI::VERSION
  s.summary     = 'DCI for Ruby'
  s.description = 'A faithful, if small, implementation of Data, Context and ' \
                  'Interaction (DCI) for Ruby: a Role class and a Context class.'

  s.authors  = ['Trans']
  s.email    = ['transfire@gmail.com']
  s.homepage = 'https://github.com/rubyworks/dci'
  s.license  = 'BSD-2-Clause'

  s.metadata = {
    'source_code_uri'   => 'https://github.com/rubyworks/dci',
    'bug_tracker_uri'   => 'https://github.com/rubyworks/dci/issues',
    'changelog_uri'     => 'https://github.com/rubyworks/dci/blob/master/HISTORY.md',
    'documentation_uri' => 'https://rubydoc.info/gems/dci'
  }

  s.required_ruby_version = '>= 3.1'

  s.files         = Dir['lib/**/*.rb', 'demo/**/*', 'README.md', 'HISTORY.md', 'COPYING.md']
  s.require_paths = ['lib']

  s.add_development_dependency 'rake', '>= 13'
  s.add_development_dependency 'qed', '>= 3.0'
  s.add_development_dependency 'ae', '>= 1.9'
end
