Rails.application.routes.draw do
  root 'news#home'
  
  # 이 줄을 추가하세요! (뉴스 새로고침 기능)
  get 'news/refresh', to: 'news#refresh', as: 'refresh_news'
end