DELETE FROM post_tag;

ALTER TABLE post_tag AUTO_INCREMENT = 1;

INSERT INTO post_tag(tag_id,tag_name)
VALUES (1,'일반'),(2,'운동'),(3,'질문'),(4,'태그없음');

