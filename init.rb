Redmine::Plugin.register :redmine_tx_advanced_members do
  name 'Redmine Tx Advanced Members plugin'
  author 'KiHyun Kang'
  description 'This is a plugin for Redmine'
  version '0.0.1'
  url 'http://example.com/path/to/plugin'
  author_url 'http://example.com/about'
end


Rails.application.config.after_initialize do
  require_dependency File.expand_path('lib/tx_advanced_user_helper', File.dirname(__FILE__))
  require_dependency File.expand_path('lib/tx_advanced_user_hook', File.dirname(__FILE__))
  require_dependency File.expand_path('lib/tx_advanced_user_patch', File.dirname(__FILE__))

  #ApplicationController.helper TxAdvancedMembersHelper
  User.send(:include, TxAdvancedUserPatch)
  Group.send(:include, TxAdvancedUserPatch)
end
