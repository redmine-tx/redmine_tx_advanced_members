class TxAdvancedUserHook < Redmine::Hook::ViewListener
    include Redmine::I18n
    def view_layouts_base_html_head(context)
      if context[:request].params[:controller] == 'users' then
        if context[:request].params[:action] == 'index' then
          users = context[:controller].instance_variable_get(:@users)
          
          o = <<EOS
          <script>
            $(function() {            
              var header_obj = $('<th>#{l(:field_is_exception)}</th>');
              header_obj.insertAfter($('table.users thead tr th')[5]);
  
              // 데이터 준비
              var users = #{ users.map { |user| [
                user.is_exception ? "🚫" : ""
              ] }.to_json };  
              
              $('table.users tbody tr').slice(0).find('td:eq(6)').each(function(index, element) {
                $(element).before($('<td>'+users[index][0]+'</td>'));
              });
            });
          </script>
EOS
          o
        elsif ['edit', 'new'].include?(context[:request].params[:action]) then
          user = context[:controller].instance_variable_get(:@user)
          
          o = <<EOS
          <script>
            $(function() {
              // 체크박스 생성
              var checkboxFields = [
                { name: 'is_exception', label: '#{l(:field_is_exception)}', checked: #{user.is_exception}}
              ];
  
              var checkboxHtml = checkboxFields.map(function(field) {
                return '<p>' +
                        '<label for="user_' + field.name + '">' + field.label + '</label>' +
                        '<input type="hidden" name="user[' + field.name + ']" value="0" />' +
                        '<input type="checkbox" name="user[' + field.name + ']" value="1" ' +
                        (field.checked ? 'checked' : '') + 
                        ' id="user_' + field.name + '" />' +
                        '</p>';
              }).join('');
  
              // 체크박스 삽입
              $('p label[for="user_admin"]').parent().after(checkboxHtml);              
            });
          </script>
EOS
          o
        end
      elsif context[:request].params[:controller] == 'groups' then
=begin
        if context[:request].params[:action] == 'edit' then
          group = context[:controller].instance_variable_get(:@group)          

          o = <<EOS
          <script>
            $(function() {
              var dm_url_html = '<p>' +
                                '<label for="group_dm_url">' + '#{l(:field_dm_url)}' + '</label>' +
                                '<input type="text" name="group[dm_url]" value="#{group.dm_url}" size="60" />' +
                                '</p>';

              $('p label[for="group_name"]').parent().after(dm_url_html);
            });
          </script>
EOS
          o
        end
=end
      end
    end
  end 
  