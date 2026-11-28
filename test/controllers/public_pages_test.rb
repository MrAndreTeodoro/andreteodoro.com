require "test_helper"

class PublicPagesTest < ActionDispatch::IntegrationTest
  test "public pages are accessible without signing in" do
    [ root_path, sports_path, sport_path("crossfit"), books_path, gear_index_path,
      projects_path, project_path(projects(:startup_one)), blog_path ].each do |path|
      get path
      assert_response :success, "expected #{path} to be public"
    end
  end

  test "published blog post is accessible without signing in" do
    get blog_post_path(blog_posts(:published_one).slug)
    assert_response :success
  end

  test "blog can be filtered by year" do
    get blog_path(year: blog_posts(:published_one).published_at.year)
    assert_response :success
  end

  test "admin still requires signing in" do
    get admin_root_path
    assert_redirected_to new_session_path
  end
end
