require 'redmine'

Rails.application.config.to_prepare do
  require_dependency 'redmine_env_banner/hooks'
end

Redmine::Plugin.register :redmine_env_banner do
  name 'Environment Banner'
  author 'Redmine Stager'
  description 'Zeigt eine konfigurierbare Leiste (DEV/STAGING) oben im Redmine UI.'
  version '0.1.0'
  settings default: {
    'enabled' => true,
    'banner_text' => 'DEV',
    'banner_color' => '#c62828',
    'text_color' => '#ffffff'
  }, partial: 'settings/env_banner'
end

