module TxAdvancedUserHelper
    def self.is_exception?( user_id )
        all_users.select { |user| user.id == user_id }.first.is_exception
    end

    @@all_users = nil
    @@all_user_updated_at = nil

    def self.all_users
        if @@all_users.nil? || @@all_user_updated_at < Time.now - 5.minute then
            @@all_users = User.all
            @@all_user_updated_at = Time.now
        end
        @@all_users
    end
end