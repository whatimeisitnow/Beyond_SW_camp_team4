-- 1. region
CREATE TABLE region (
    region_id BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NULL,
    PRIMARY KEY (region_id)
);

-- 2. users
CREATE TABLE users (
    user_id BIGINT NOT NULL AUTO_INCREMENT,
    role_code ENUM('C','H','A') NULL,
    username VARCHAR(255) NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255) NULL,
    phone VARCHAR(20) NULL,
    status VARCHAR(50) NULL,
    created_at DATETIME NULL,
    updated_at DATETIME NULL,
    PRIMARY KEY (user_id)
);

-- 3. sports_category
CREATE TABLE sports_category (
    category_id BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(50) NULL,
    PRIMARY KEY (category_id)
);

-- 4. facility
CREATE TABLE facility (
    facility_id BIGINT NOT NULL AUTO_INCREMENT,
    type ENUM('indoor', 'outdoor') NULL,
    name VARCHAR(200) NULL,
    capacity INT NULL,
    description TEXT NOT NULL,
    status ENUM('active','closed','deleted') NULL,
    address VARCHAR(300) NULL,
    is_reservable TINYINT(1) NULL,
    region_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    report_id BIGINT NOT NULL,
    created_at DATE NULL,
    updated_at DATE NULL,
    PRIMARY KEY (facility_id),
    FOREIGN KEY (region_id) REFERENCES region(region_id),
    FOREIGN KEY (category_id) REFERENCES sports_category(category_id)
);

-- 5. post
CREATE TABLE post (
    post_id BIGINT NOT NULL AUTO_INCREMENT,
    board_id BIGINT NOT NULL,
    PRIMARY KEY (post_id)
);

-- 6. board
CREATE TABLE board (
    board_id BIGINT NOT NULL AUTO_INCREMENT,
    board_type ENUM('POST','QNA','RECRUIT') NULL COMMENT '게시판 타입을 POST/QNA/RECRUIT으로 게시판 테이블에서 정함',
    title TEXT NULL,
    content TEXT NULL,
    view_count INT NULL,
    regis_date DATETIME NULL,
    mod_date DATETIME NULL,
    is_deleted BOOLEAN NULL DEFAULT FALSE,
    user_id BIGINT NULL,
    category_id BIGINT NULL,
    PRIMARY KEY (board_id),
    FOREIGN KEY (category_id) REFERENCES sports_category(category_id)
);

-- 7. facility_images
CREATE TABLE facility_images (
    image_id BIGINT NOT NULL AUTO_INCREMENT,
    image_url VARCHAR(255) NULL,
    description VARCHAR(200) NULL,
    facility_id BIGINT NOT NULL,
    PRIMARY KEY (image_id),
    FOREIGN KEY (facility_id) REFERENCES facility(facility_id)
);

-- 8. facility_business_hours
CREATE TABLE facility_business_hours (
    business_hour_id BIGINT NOT NULL AUTO_INCREMENT,
    day_of_week ENUM('MON','TUE','WED','THU','FRI','SAT','SUN') NOT NULL,
    open_time TIME NOT NULL,
    close_time TIME NOT NULL,
    is_closed TINYINT(1) NOT NULL,
    facility_id BIGINT NOT NULL,
    PRIMARY KEY (business_hour_id),
    FOREIGN KEY (facility_id) REFERENCES facility(facility_id)
);

-- 9. host_profile
CREATE TABLE host_profile (
    user_id BIGINT NOT NULL,
    representative_name VARCHAR(255) NULL,
    description TEXT NULL,
    contact_num VARCHAR(50) NULL,
    business_license VARCHAR(50) NULL,
    settlement_account VARCHAR(50) NULL,
    settlement_verified BOOLEAN NULL,
    facility_id BIGINT NOT NULL,
    PRIMARY KEY (user_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (facility_id) REFERENCES facility(facility_id)
);

-- 10. customer_profile
CREATE TABLE customer_profile (
    user_id BIGINT NOT NULL,
    nickname VARCHAR(50) NULL,
    gender CHAR(1) NULL,
    birth_date DATE NULL,
    profile_image VARCHAR(255) NULL,
    notification_setting BOOLEAN NULL,
    PRIMARY KEY (user_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 11. review
CREATE TABLE review (
    review_id BIGINT NOT NULL AUTO_INCREMENT,
    recommendation BOOLEAN NOT NULL,
    description TEXT NULL,
    reply TEXT NULL,
    rating DECIMAL(2,1) NULL,
    facility_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    report_id BIGINT NOT NULL,
    created_at DATE NULL,
    updated_at DATE NULL,
    PRIMARY KEY (review_id),
    FOREIGN KEY (facility_id) REFERENCES facility(facility_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 12. review_recommend
CREATE TABLE review_recommend (
    like_id BIGINT NOT NULL AUTO_INCREMENT,
    review_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    PRIMARY KEY (like_id, review_id, user_id),
    FOREIGN KEY (review_id) REFERENCES review(review_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 13. post_like
CREATE TABLE post_like (
    like_id BIGINT NOT NULL AUTO_INCREMENT,
    like_datetime DATETIME NULL,
    post_id BIGINT NULL,
    user_id BIGINT NULL,
    PRIMARY KEY (like_id),
    FOREIGN KEY (post_id) REFERENCES post(post_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 14. product_search
CREATE TABLE product_search (
    search_id VARCHAR(255) NOT NULL,
    price INT NULL,
    resv_date DATE NULL,
    user_count INT NULL,
    sport_type VARCHAR(50) NULL,
    resv BOOLEAN NULL,
    user_id BIGINT NOT NULL,
    PRIMARY KEY (search_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 15. review_recommend
-- 이미 위에 포함됨

-- 16. recruit
CREATE TABLE recruit (
    recruit_id BIGINT NOT NULL AUTO_INCREMENT,
    recruiting_num INT NULL,
    board_id BIGINT NULL,
    PRIMARY KEY (recruit_id),
    FOREIGN KEY (board_id) REFERENCES board(board_id)
);

-- 17. recruit_appliance
CREATE TABLE recruit_appliance (
    apply_id BIGINT NOT NULL AUTO_INCREMENT,
    apply_date DATETIME NULL,
    is_canceled BOOLEAN NULL DEFAULT FALSE,
    is_accepted BOOLEAN NULL DEFAULT FALSE,
    recruit_id BIGINT NULL,
    user_id BIGINT NULL,
    PRIMARY KEY (apply_id),
    FOREIGN KEY (recruit_id) REFERENCES recruit(recruit_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 18. reservation
CREATE TABLE reservation (
    resv_id VARCHAR(255) NOT NULL,
    facility_id2 BIGINT NOT NULL,
    resv_confirm VARCHAR(255) NULL,
    resv_modify VARCHAR(200) NOT NULL,
    resv_fixed VARCHAR(255) NULL,
    resv_cancel VARCHAR(255) NOT NULL,
    resv_notice VARCHAR(255) NULL,
    search_id VARCHAR(255) NULL,
    cancel_approval CHAR(1) NULL,
    cancel_rejection CHAR(1) NULL,
    user_id BIGINT NOT NULL,
    PRIMARY KEY (resv_id, facility_id2),
    FOREIGN KEY (facility_id2) REFERENCES facility(facility_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 19. qna
CREATE TABLE qna (
    qna_id BIGINT NOT NULL AUTO_INCREMENT,
    board_id BIGINT NULL,
    is_public BOOLEAN NULL,
    PRIMARY KEY (qna_id),
    FOREIGN KEY (board_id) REFERENCES board(board_id)
);

-- 20. qna_comment
CREATE TABLE qna_comment (
    comment_id BIGINT NOT NULL AUTO_INCREMENT,
    content TEXT NULL,
    mod_day DATETIME NULL,
    regis_day DATETIME NULL,
    is_deleted BOOLEAN NULL DEFAULT FALSE,
    qna_id BIGINT NULL,
    user_id BIGINT NULL,
    PRIMARY KEY (comment_id),
    FOREIGN KEY (qna_id) REFERENCES qna(qna_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 21. comment
CREATE TABLE comment (
    comment_id BIGINT NOT NULL AUTO_INCREMENT,
    content TEXT NULL,
    regis_day DATETIME NULL,
    mod_day DATETIME NULL,
    is_deleted BOOLEAN NULL DEFAULT FALSE,
    post_id BIGINT NULL,
    recruit_id BIGINT NOT NULL,
    PRIMARY KEY (comment_id),
    FOREIGN KEY (post_id) REFERENCES post(post_id),
    FOREIGN KEY (recruit_id) REFERENCES recruit(recruit_id)
);

-- 22. report
CREATE TABLE report (
    report_id BIGINT NOT NULL AUTO_INCREMENT,
    reason VARCHAR(255) NULL,
    handled_at DATETIME NULL,
    status ENUM('PENDING','HANDLED','REJECTED') NULL,
    user_id BIGINT NOT NULL,
    PRIMARY KEY (report_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 23. report_count
CREATE TABLE report_count (
    report_id BIGINT NOT NULL,
    facility_id BIGINT NOT NULL,
    board_id BIGINT NOT NULL,
    comment_id BIGINT NOT NULL,
    review_id BIGINT NOT NULL,
    PRIMARY KEY (report_id),
    FOREIGN KEY (report_id) REFERENCES report(report_id)
);

-- 24. total_report
CREATE TABLE total_report (
    report2_id BIGINT NOT NULL,
    usage_rate DECIMAL(5,2) NULL,
    popular_time VARCHAR(255) NULL,
    popular_facility VARCHAR(255) NULL,
    cancel_rate DECIMAL NULL,
    total_revenue DECIMAL NULL,
    report_date DATE NULL,
    resv_id VARCHAR(255) NOT NULL,
    facility_id BIGINT NOT NULL,
    PRIMARY KEY (report2_id),
    FOREIGN KEY (facility_id) REFERENCES facility(facility_id)
);
