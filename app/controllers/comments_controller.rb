# class CommentsController < ApplicationController
#   before_action :set_post, only: [:new, :create]
#   before_action :set_comment, only: %i[ show edit update destroy ]

#   # GET /comments or /comments.json
#   def index
#     @comments = Comment.all
#   end

#   # GET /comments/1 or /comments/1.json
#   def show
#   end

#   # GET /comments/new
#   def new
#     @comment = Comment.new
#   end

#   # GET /comments/1/edit
#   def edit
#   end

#   # POST /comments or /comments.json
#   def create
#     # @comment = @post.current_user.comments.build(comment_params)
#         @comment = @post.comments.build(comment_params.merge(user_id: current_user.id))

     

#     respond_to do |format|
#       if @comment.save
#         format.html { redirect_to @comment, notice: "Comment was successfully created." }
#         format.json { render :show, status: :created, location: @comment }
#       else
#         format.html { render :new, status: :unprocessable_entity }
#         format.json { render json: @comment.errors, status: :unprocessable_entity }
#       end
#     end
#   end

#   # PATCH/PUT /comments/1 or /comments/1.json
#   def update
#     respond_to do |format|
#       if @comment.update(comment_params)
#         format.html { redirect_to @comment, notice: "Comment was successfully updated." }
#         format.json { render :show, status: :ok, location: @comment }
#       else
#         format.html { render :edit, status: :unprocessable_entity }
#         format.json { render json: @comment.errors, status: :unprocessable_entity }
#       end
#     end
#   end

#   # DELETE /comments/1 or /comments/1.json
#   def destroy
#     @comment.destroy!

#     respond_to do |format|
#       format.html { redirect_to comments_path, status: :see_other, notice: "Comment was successfully destroyed." }
#       format.json { head :no_content }
#     end
#   end

#   private
#     def set_post
#       @post = Post.find(params[:post_id])  # This ensures the post is set
#     end
#     # Use callbacks to share common setup or constraints between actions.
#     def set_comment
#       @comment = Comment.find(params.expect(:id))
#     end

#     # Only allow a list of trusted parameters through.
#     def comment_params
#       params.expect(comment: [ :user_id, :post_id, :comment ])
#     end
# end



# class CommentsController < ApplicationController
#   before_action :set_post, only: [:new, :create]

  

#   # GET /posts/:post_id/comments/new
#   def new
#     @comment = Comment.new
#   end

#   # POST /posts/:post_id/comments
#   def create
#     # Create a new comment for the specified post
#     @comment = @post.comments.build(comment_params.merge(user_id: current_user.id))

#     # Attempt to save the comment
#     if @comment.save
#       redirect_to @post, notice: "Comment was successfully created."
#     else
#       # If saving fails, render the new comment form again with errors
#       render :new, status: :unprocessable_entity
#     end
#   end

#   private

#   # Set the post based on the post_id in the URL
#   def set_post
#     @post = Post.find(params[:post_id])
#   end

#   # Strong parameters for comment creation
#   def comment_params
#     params.require(:comment).permit(:comment) # Assuming 'comment' is the text field
#   end
# end






class CommentsController < ApplicationController
  before_action :set_post, only: [:create]

  def create
    # Associate the comment with the current post and the current user
    @comment = @post.comments.build(comment_params.merge(user_id: current_user.id))

    if @comment.save
      redirect_to posts_path, notice: "Comment was successfully created."
    else
      redirect_to posts_path, alert: "There was an error saving your comment."
    end
  end

  private

  def set_post
    @post = Post.find(params[:post_id])  # Ensure we're finding the correct post
  end

  def comment_params
    params.require(:comment).permit(:comment)  # Only allow the comment content
  end
end
