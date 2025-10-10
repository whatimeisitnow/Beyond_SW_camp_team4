-- 좋아요 수 기준 Top 10 인기 게시물
SELECT
  p.post_id,
  p.title,
  COUNT(pl.like_datetime) AS like_count,
  MAX(pl.like_datetime)   AS last_liked_at
FROM post_like pl
JOIN post p ON p.post_id = pl.post_id
GROUP BY p.post_id, p.title
ORDER BY like_count DESC, last_liked_at DESC
LIMIT 10;
