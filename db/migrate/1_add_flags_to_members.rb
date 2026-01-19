class AddFlagsToMembers < ActiveRecord::Migration[5.2]
  def up
    add_column :users, :is_exception, :boolean, null: false, default: false
    
=begin redmine_slack 플러그인으로 이동
    # User용 slack_url 커스텀 필드 추가
    UserCustomField.create!(
      name: 'slack_url',
      field_format: 'string',
      is_required: false,
      is_for_all: true,
      searchable: false,
      editable: true,
      visible: true
    ) unless UserCustomField.find_by(name: 'slack_url')
    
    # Group용 slack_url 커스텀 필드 추가
    GroupCustomField.create!(
      name: 'slack_url',
      field_format: 'string',
      is_required: false,
      is_for_all: true,
      searchable: false,
      editable: true,
      visible: true
    ) unless GroupCustomField.find_by(name: 'slack_url')
    
    # Project용 slack_url 커스텀 필드 추가
    ProjectCustomField.create!(
      name: 'slack_url',
      field_format: 'string',
      is_required: false,
      is_for_all: true,
      searchable: false,
      editable: true,
      visible: true
    ) unless ProjectCustomField.find_by(name: 'slack_url')
=end
  end

  def down
    remove_column :users, :is_exception
=begin redmine_slack 플러그인으로 이동
    # User용 slack_url 커스텀 필드 삭제
    user_field = UserCustomField.find_by(name: 'slack_url')
    user_field&.destroy
    
    # Group용 slack_url 커스텀 필드 삭제
    group_field = GroupCustomField.find_by(name: 'slack_url')
    group_field&.destroy
    
    # Project용 slack_url 커스텀 필드 삭제
    project_field = ProjectCustomField.find_by(name: 'slack_url')
    project_field&.destroy
=end
  end
end 
    
  