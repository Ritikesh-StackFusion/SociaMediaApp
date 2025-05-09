class LikesController < ApplicationController
  before_action :authenticate_user!  # Optional: Ensures the user is logged in

  def toggle_like
    # Determine the likeable (Post or Comment)
    likeable = find_likeable

    # Find existing like (if any)
    like = Like.find_by(user: current_user, likeable: likeable)

    if like
      # If already liked, unlike it
      like.destroy
      liked = false
    else
      # If not liked yet, create like
      likeable.likes.create(user: current_user)
      liked = true
    end

    # Respond with updated like status and count (use JSON or HTML)
    respond_to do |format|
      format.html { redirect_back fallback_location: root_path }
      format.json { render json: { liked: liked, like_count: likeable.likes.count } }
    end
  end

  private

  def find_likeable
    params[:likeable_type].constantize.find(params[:likeable_id])
  end
end
