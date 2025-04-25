class DiscountsController < ApplicationController
    protect_from_forgery with: :null_session

    def create
        discount = Discount.new(discount_params)            

        if discount.save
            render json: {success: true, message: "Discount created successfully", data: discount}, status: :created
        else
            render json: {success: false, errors: discount.errors.full_messages}, status: :unprocessable_entity
        end
    end
  
    private
  
    def discount_params
        params.require(:discount).permit(
            :title,
            :discount_code,
            :discount_value,
            :min_quantity,
            :max_uses,
            :discount_type,
            :product_id,
            :category_id,
            :role_id,
            :starts_at,
            :ends_at,
            :eligibility_type,
            :eligibility_value,
            :combinable
        )
    end
end