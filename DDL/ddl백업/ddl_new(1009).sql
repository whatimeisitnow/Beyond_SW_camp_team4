-- 1) users
CREATE TABLE IF NOT EXISTS users (
  user_id     BIGINT NOT NULL AUTO_INCREMENT,
  role_code   ENUM('C','H','A') NULL,
  username    VARCHAR(255) NULL,
  password    VARCHAR(255) NOT NULL,
  email       VARCHAR(255) NULL,
  phone       VARCHAR(255) NULL,
  status      VARCHAR(255) NULL,
  created_at  DATETIME NULL,
  updated_at  DATETIME NULL,
  PRIMARY KEY (user_id)
) ENGINE=InnoDB;

-- 2) region
CREATE TABLE IF NOT EXISTS region (
  region_id BIGINT NOT NULL AUTO_INCREMENT,
  name      VARCHAR(100) NULL,
  PRIMARY KEY (region_id)
) ENGINE=InnoDB;

-- 3) sports_category
CREATE TABLE IF NOT EXISTS sports_category (
  category_id BIGINT NOT NULL,
  name        VARCHAR(10) NULL,
  PRIMARY KEY (category_id)
) ENGINE=InnoDB;

-- 4) post_category
CREATE TABLE IF NOT EXISTS post_tag (
  tag_id   BIGINT NOT NULL,
  tag_name VARCHAR(50) NULL,
  PRIMARY KEY (tag_id)
) ENGINE=InnoDB;

-- 5) recruit_category
CREATE TABLE IF NOT EXISTS recruit_category (
  category_id   BIGINT NOT NULL,
  category_name VARCHAR(50) NULL,
  PRIMARY KEY (category_id)
) ENGINE=InnoDB;

-- 6) recruit_location
CREATE TABLE IF NOT EXISTS recruit_location (
  location_id   BIGINT NOT NULL,
  location_name VARCHAR(50) NULL,
  PRIMARY KEY (location_id)
) ENGINE=InnoDB;

-- 7) report (→ users)
CREATE TABLE IF NOT EXISTS report (
  report_id  BIGINT NOT NULL,
  reason      VARCHAR(255) NULL,
  handled_at DATETIME NULL,
  status     ENUM('PENDING','HANDLED','REJECTED') NULL,
  user_id    BIGINT NOT NULL,
  PRIMARY KEY (report_id),
  CONSTRAINT fk_report_user
    FOREIGN KEY (user_id) REFERENCES users (user_id)
) ENGINE=InnoDB;

-- 8) facility (→ region, sports_category, report)
CREATE TABLE IF NOT EXISTS facility (
  facility_id   BIGINT NOT NULL AUTO_INCREMENT,
  type          ENUM('indoor','outdoor') NULL,
  name          VARCHAR(200) NULL,
  capacity      INT NULL,
  description   TEXT NOT NULL,
  status        ENUM('active','closed','deleted') NULL,
  address       VARCHAR(300) NULL,
  is_reservable TINYINT(1) NULL,
  region_id     BIGINT NOT NULL,
  created_at    DATE NOT NULL,
  updated_at    DATE NULL,
  category_id   BIGINT NOT NULL,
  report_id     BIGINT NOT NULL,
  PRIMARY KEY (facility_id),
  CONSTRAINT fk_fac_region
    FOREIGN KEY (region_id) REFERENCES region (region_id),
  CONSTRAINT fk_fac_sportscat
    FOREIGN KEY (category_id) REFERENCES sports_category (category_id),
  CONSTRAINT fk_fac_report
    FOREIGN KEY (report_id) REFERENCES report (report_id)
) ENGINE=InnoDB;

-- 9) facility_images (→ facility)
CREATE TABLE IF NOT EXISTS facility_images (
  image_id    BIGINT NOT NULL AUTO_INCREMENT,
  image_url   VARCHAR(255) NULL,
  description VARCHAR(200) NULL,
  facility_id BIGINT NOT NULL,
  PRIMARY KEY (image_id),
  CONSTRAINT fk_fimg_fac
    FOREIGN KEY (facility_id) REFERENCES facility (facility_id)
) ENGINE=InnoDB;

-- 10) facility_business_hours (→ facility)
CREATE TABLE IF NOT EXISTS facility_business_hours (
  business_hour_id BIGINT NOT NULL AUTO_INCREMENT,
  is_holiday      ENUM('MON','TUE','WED','THU','FRI','SAT','SUN') NULL,
  open_time        TIME NOT NULL,
  close_time       TIME NOT NULL,
  is_closed        TINYINT(1) NOT NULL,
  facility_id      BIGINT NOT NULL,
  PRIMARY KEY (business_hour_id),
  CONSTRAINT fk_fbh_fac
    FOREIGN KEY (facility_id) REFERENCES facility (facility_id)
) ENGINE=InnoDB;

-- 11) product_search (→ users)
CREATE TABLE IF NOT EXISTS product_search (
  search_id  VARCHAR(255) NOT NULL,
  price      INT NULL,
  resv_date  DATE NULL,
  user_count INT NULL,
  sport_type VARCHAR(255) NULL,
  resv       BOOLEAN NULL,
  user_id    BIGINT NOT NULL,
  PRIMARY KEY (search_id),
  CONSTRAINT fk_ps_user
    FOREIGN KEY (user_id) REFERENCES users (user_id)
) ENGINE=InnoDB;

-- 12) reservation (→ facility, users, product_search)
--     total_report가 resv_id만 참조할 수 있도록 보조 UNIQUE를 둔다.
CREATE TABLE IF NOT EXISTS reservation (
  resv_id          VARCHAR(255) NOT NULL,
  facility_id2     BIGINT NOT NULL,
  resv_confirm     VARCHAR(255) NULL,
  resv_modify      VARCHAR(200) NOT NULL,
  resv_fixed       VARCHAR(255) NULL,
  resv_cancel      VARCHAR(255) NOT NULL,
  resv_notice      VARCHAR(255) NULL,
  search_id        VARCHAR(255) NULL,
  cancel_approval  CHAR(1) NULL,
  cancel_rejection CHAR(1) NULL,
  user_id          BIGINT NOT NULL,
  PRIMARY KEY (resv_id, facility_id2),
  UNIQUE KEY uq_resv_only (resv_id),
  CONSTRAINT fk_resv_fac
    FOREIGN KEY (facility_id2) REFERENCES facility (facility_id),
  CONSTRAINT fk_resv_user
    FOREIGN KEY (user_id) REFERENCES users (user_id),
  CONSTRAINT fk_resv_ps
    FOREIGN KEY (search_id) REFERENCES product_search (search_id)
) ENGINE=InnoDB;

-- 13) review (→ facility, users, report)
CREATE TABLE IF NOT EXISTS review (
  review_id      BIGINT NOT NULL AUTO_INCREMENT,
  recommendatoin BOOLEAN NOT NULL,
  description    TEXT NULL,
  reply          TEXT NULL,
  rating         DECIMAL(2,1) NULL,
  facility_id    BIGINT NOT NULL,
  user_id        BIGINT NOT NULL,
  report_id      BIGINT NOT NULL,
  created_at     DATE NOT NULL,
  updated_at     DATE NULL,
  PRIMARY KEY (review_id),
  CONSTRAINT fk_review_fac
    FOREIGN KEY (facility_id) REFERENCES facility (facility_id),
  CONSTRAINT fk_review_user
    FOREIGN KEY (user_id) REFERENCES users (user_id),
  CONSTRAINT fk_review_report
    FOREIGN KEY (report_id) REFERENCES report (report_id)
) ENGINE=InnoDB;

-- 14) review_recommend (→ review, users)
CREATE TABLE IF NOT EXISTS review_recommend (
  like_id   BIGINT NOT NULL AUTO_INCREMENT,
  review_id BIGINT NOT NULL,
  user_id   BIGINT NOT NULL,
  PRIMARY KEY (like_id, review_id, user_id),
  CONSTRAINT fk_rr_review
    FOREIGN KEY (review_id) REFERENCES review (review_id),
  CONSTRAINT fk_rr_user
    FOREIGN KEY (user_id)   REFERENCES users (user_id)
) ENGINE=InnoDB;

-- 15) customer_profile (→ users)
CREATE TABLE IF NOT EXISTS customer_profile (
  user_id              BIGINT NOT NULL,
  nickname             VARCHAR(255) NULL,
  gender               CHAR(1) NULL,
  birth_date           DATE NULL,
  profile_image        VARCHAR(255) NULL,
  notification_setting BOOLEAN NULL,
  PRIMARY KEY (user_id),
  CONSTRAINT fk_customer_user
    FOREIGN KEY (user_id) REFERENCES users (user_id)
) ENGINE=InnoDB;

-- 16) qna (→ users)
CREATE TABLE IF NOT EXISTS qna (
  qna_id        BIGINT NOT NULL,
  is_public     TINYINT(1) NULL,
  title         VARCHAR(100) NULL,
  content       TEXT NULL,
  register_time DATETIME NULL,
  user_id       BIGINT NOT NULL,
  PRIMARY KEY (qna_id),
  CONSTRAINT fk_qna_user
    FOREIGN KEY (user_id) REFERENCES users (user_id)
) ENGINE=InnoDB;

-- 17) qna_reply (→ qna)
CREATE TABLE IF NOT EXISTS qna_reply (
  qna_id        BIGINT NOT NULL,
  content       TEXT NULL,
  register_time DATETIME NULL,
  user_id       BIGINT NOT NULL,
  PRIMARY KEY (qna_id),
  CONSTRAINT fk_qnarep_qna
    FOREIGN KEY (qna_id) REFERENCES qna (qna_id)
) ENGINE=InnoDB;

-- 18) post_ (→ post_category, users)
CREATE TABLE IF NOT EXISTS post (
  post_id      BIGINT NOT NULL AUTO_INCREMENT,
  title        VARCHAR(100) NULL,
  content      TEXT NULL,
  tag_id  	   BIGINT NOT NULL,
  register_day DATETIME NULL,
  modify_day   DATETIME NULL,
  is_deleted   TINYINT(1) NULL,
  view_count   BIGINT NULL,
  user_id      BIGINT NOT NULL,
  PRIMARY KEY (post_id),
  CONSTRAINT fk_post_cat
    FOREIGN KEY (tag_id) REFERENCES post_tag (tag_id),
  CONSTRAINT fk_post_user
    FOREIGN KEY (user_id) REFERENCES users (user_id)
) ENGINE=InnoDB;

-- 19) post_like (→ post_, users)
CREATE TABLE IF NOT EXISTS post_like (
  like_id       BIGINT NOT NULL AUTO_INCREMENT,
  like_datetime DATETIME NULL,
  post_id       BIGINT NULL,
  user_id       BIGINT NOT NULL,
  PRIMARY KEY (like_id),
  CONSTRAINT fk_pl_post
    FOREIGN KEY (post_id) REFERENCES post (post_id),
  CONSTRAINT fk_pl_user
    FOREIGN KEY (user_id) REFERENCES users (user_id)
) ENGINE=InnoDB;

-- 20) post_comment (→ post_, users)
CREATE TABLE IF NOT EXISTS post_comment (
  comment_id BIGINT NOT NULL AUTO_INCREMENT,
  comment    TEXT NULL,
  regis_day  DATETIME NULL,
  mod_day    DATETIME NULL,
  is_deleted TINYINT(1) NULL DEFAULT 0,
  post_id    BIGINT NULL,
  user_id    BIGINT NOT NULL,
  PRIMARY KEY (comment_id),
  CONSTRAINT fk_pc_post
    FOREIGN KEY (post_id) REFERENCES post (post_id),
  CONSTRAINT fk_pc_user
    FOREIGN KEY (user_id) REFERENCES users (user_id)
) ENGINE=InnoDB;

-- 21) recruit (→ recruit_location, recruit_category, users)
CREATE TABLE IF NOT EXISTS recruit (
  recruit_id    BIGINT NOT NULL,
  recruit_title VARCHAR(200) NULL,
  decription    VARCHAR(200) NULL,
  recruit_num   INT NULL,
  location_id   BIGINT NOT NULL,
  register_day  DATETIME NULL,
  deadline      DATETIME NULL,
  is_deleted    TINYINT(1) NULL,
  is_closed     TINYINT(1) NULL,
  category_id   BIGINT NOT NULL,
  user_id       BIGINT NOT NULL,
  PRIMARY KEY (recruit_id),
  CONSTRAINT fk_recruit_loc
    FOREIGN KEY (location_id) REFERENCES recruit_location (location_id),
  CONSTRAINT fk_recruit_cat
    FOREIGN KEY (category_id) REFERENCES recruit_category (category_id),
  CONSTRAINT fk_recruit_user
    FOREIGN KEY (user_id) REFERENCES users (user_id)
) ENGINE=InnoDB;

-- 22) recruit_apply (→ recruit, users)
CREATE TABLE IF NOT EXISTS recruit_apply (
  applier_id BIGINT NOT NULL AUTO_INCREMENT,
  apply_day  DATETIME NULL,
  is_accepted TINYINT(1) NULL,
  message     TEXT NULL,
  is_canceled TINYINT(1) NULL,
  recruit_id  BIGINT NOT NULL,
  user_id     BIGINT NOT NULL,
  PRIMARY KEY (applier_id),
  CONSTRAINT fk_rapply_recruit
    FOREIGN KEY (recruit_id) REFERENCES recruit (recruit_id),
  CONSTRAINT fk_rapply_user
    FOREIGN KEY (user_id)    REFERENCES users (user_id)
) ENGINE=InnoDB;

-- 23) report_count (→ report, facility, review, post_, recruit, post_comment)
CREATE TABLE IF NOT EXISTS report_count (
  report_id   BIGINT NOT NULL,
  facility_id BIGINT NULL,
  review_id   BIGINT NULL,
  post_id     BIGINT NULL,
  recruit_id  BIGINT NULL,
  comment_id2 BIGINT NULL,
  PRIMARY KEY (report_id),
  CONSTRAINT fk_rc_report
    FOREIGN KEY (report_id)  REFERENCES report (report_id),
  CONSTRAINT fk_rc_facility
    FOREIGN KEY (facility_id) REFERENCES facility (facility_id),
  CONSTRAINT fk_rc_review
    FOREIGN KEY (review_id)  REFERENCES review (review_id),
  CONSTRAINT fk_rc_post
    FOREIGN KEY (post_id)    REFERENCES post (post_id),
  CONSTRAINT fk_rc_recruit
    FOREIGN KEY (recruit_id) REFERENCES recruit (recruit_id),
  CONSTRAINT fk_rc_pcomment
    FOREIGN KEY (comment_id2) REFERENCES post_comment (comment_id)
) ENGINE=InnoDB;

-- 24) total_report (→ reservation, facility)
CREATE TABLE IF NOT EXISTS total_report (
  report2_id       BIGINT NOT NULL,
  usage_rate       DECIMAL(5,2) NULL,
  popular_time     VARCHAR(255) NULL,
  popular_facility VARCHAR(255) NULL,
  cancel_rate      DECIMAL NULL,
  total_revenue    DECIMAL NULL,
  report_date      DATE NULL,
  resv_id          VARCHAR(255) NOT NULL,
  facility_id      BIGINT NOT NULL,
  PRIMARY KEY (report2_id),
  CONSTRAINT fk_tr_resv
    FOREIGN KEY (resv_id)   REFERENCES reservation (resv_id),
  CONSTRAINT fk_tr_fac
    FOREIGN KEY (facility_id) REFERENCES facility (facility_id)
) ENGINE=InnoDB;
