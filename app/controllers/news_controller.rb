class NewsController < ApplicationController
  def home
    # 최신순으로 뉴스 가져오기
    @articles = Article.order(created_at: :desc)
  end

  def refresh
    # 시뮬레이션용 뉴스 데이터
    sample_news = [
      { title: "피아니스트 임윤찬, 카네기홀 데뷔 리사이틀 매진", source: "The NYT", summary: "반 클라이번 우승자 임윤찬의 뉴욕 데뷔 무대가 전석 매진되며 뜨거운 관심을 입증했습니다." },
      { title: "비엔나 필하모닉, 2026년 신년 음악회 지휘자 발표", source: "Vienna Press", summary: "전통의 신년 음악회를 이끌 차기 마에스트로가 공식 기자회견을 통해 발표되었습니다." },
      { title: "작곡가 진은숙, 새로운 오페라 초연 예정", source: "Arte", summary: "현대 음악의 거장 진은숙의 신작이 다음 달 런던에서 세계 초연됩니다." },
      { title: "첼리스트 요요마, DMZ 평화 콘서트 개최", source: "CNN Culture", summary: "음악을 통한 평화의 메시지를 전하기 위해 요요마가 한국을 방문합니다." }
    ]

    # 랜덤 선택 및 저장
    pick = sample_news.sample
    Article.create(
      title: pick[:title],
      url: "https://www.google.com/search?q=#{pick[:title]}",
      source: pick[:source],
      summary: pick[:summary]
    )

    redirect_to root_path
  end
end