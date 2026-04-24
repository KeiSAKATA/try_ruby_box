class BoxesController < ApplicationController
  def show
    @box_id = params[:id]

    @box = case @box_id
           when "a"
             BOX_A
           when "b"
             BOX_B
           else
             raise ActiveRecord::RecordNotFound
           end

    @upcase_result = @box.eval('"rubykaigi".upcase')
  end
end
