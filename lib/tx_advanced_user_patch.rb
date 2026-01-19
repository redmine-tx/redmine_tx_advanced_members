module TxAdvancedUserPatch
    extend ActiveSupport::Concern
  
    included do
      safe_attributes(
        'is_exception'
#        ,'dm_url'
        )
    end

    module ClassMethods
      def is_exception?( user_id )
        TxAdvancedUserHelper.is_exception?( user_id )
      end

      def exception_users_ids
        TxAdvancedUserHelper.all_users.select { |user| user.is_exception }.map( &:id )
      end
    end
end