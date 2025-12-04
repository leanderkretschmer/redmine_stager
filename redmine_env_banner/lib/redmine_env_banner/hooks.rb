module RedmineEnvBanner
  class Hooks < Redmine::Hook::ViewListener
    render_on :view_layouts_base_html_head, partial: 'env_banner/head'
    render_on :view_layouts_base_body_top, partial: 'env_banner/banner'
  end
end

