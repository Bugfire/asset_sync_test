#!/bin/bash

set -eu

eval "$(aws configure export-credentials --format env)"

export BUNDLE_GEMFILE=Gemfile_changed
bundle install

RAILS_ENV=production bundle exec rake assets:clobber
rm -rf public/assets
RAILS_ENV=production bundle exec rake assets:precompile &> changed.log

export BUNDLE_GEMFILE=Gemfile_original
bundle install

RAILS_ENV=production bundle exec rake assets:clobber &&
rm -rf public/assetsk
RAILS_ENV=production bundle exec rake assets:precompile &> original.log
