AssetSync.configure do |config|
  config.fog_provider = 'AWS'
  config.aws_access_key_id = ENV['AWS_ACCESS_KEY_ID']
  config.aws_secret_access_key = ENV['AWS_SECRET_ACCESS_KEY']
  config.aws_session_token = ENV['AWS_SESSION_TOKEN'] if ENV.key?('AWS_SESSION_TOKEN')
  config.fog_directory = ENV['FOG_DIRECTORY']
  config.fog_region = ENV['FOG_REGION'] || 'ap-northeast-1'

  # Increase upload threads for faster syncing
  config.concurrent_uploads = true

  # Check but never delete
  #config.existing_remote_files = 'keep'
  # Force upload
  config.existing_remote_files = 'ignore'

  # Disable ACL setting for S3 buckets with Object Ownership
  config.fog_public = false

  # Enable gzip compression
  config.compression = 'gz'

  # Automatically replace files with their equivalent gzip compressed version
  config.run_on_precompile = true

  # Log output
  config.log_silently = false
end
