CREATE TABLE `post` (
	`post_id`	NOT NULL	NOT NULL,
	`board_id`	NOT NULL	NOT NULL
);

CREATE TABLE `facility_images` (
	`image_id`	NOT NULL	NOT NULL,
	`image_url`	NOT NULL	NULL,
	`description`	VARCHAR(255)	NULL,
	`facility_id`	NOT NULL	NOT NULL
);

CREATE TABLE `sports_category` (
	`category_id`	NOT NULL	NOT NULL,
	`name`	NOT NULL	NULL
);

CREATE TABLE `facility_business_hours` (
	`business_hour_id`	NOT NULL	NOT NULL,
	`day_of_week`	NOT NULL	NULL,
	`open_time`	VARCHAR(255)	NULL,
	`close_time`	VARCHAR(255)	NULL,
	`is_closed`	NOT NULL	NULL,
	`facility_id`	NOT NULL	NOT NULL
);

CREATE TABLE `review_recommend` (
	`like_id`	NOT NULL	NOT NULL,
	`review_id`	NOT NULL	NOT NULL,
	`user_id`	NOT NULL	NOT NULL
);

CREATE TABLE `post_like` (
	`like_id`	NOT NULL	NOT NULL,
	`like_datetime`	NOT NULL	NULL,
	`post_id`	NOT NULL	NOT NULL,
	`user_id`	NOTNULL	NOT NULL
);

CREATE TABLE `product_search` (
	`search_id`	NOT NULL	NULL,
	`price`	NOT NULL	NULL,
	`resv_date`	NOTNULL	NULL,
	`user_count`	NOT NULL	NULL	COMMENT 'user_count를 통계쪽에서 쓸수도 있어서 people_count 도 사용가능',
	`sport_type`	NOT NULL	NULL,
	`resv`	NOTNULL	NULL,
	`user_id`	NOTNULL	NOT NULL
);

CREATE TABLE `host_profile` (
	`user_id`	NOT NULL	NOT NULL,
	`representative_name`	NOT NULL	NULL,
	`description`	NOT NULL	NULL,
	`contact_num`	NOT NULL	NULL,
	`business_license`	NOT NULL	NULL,
	`settlement_account`	NOT NULL	NULL,
	`settlement_verified`	NOTNULL	NULL,
	`facility_id`	NOT NULL	NOT NULL
);

CREATE TABLE `review` (
	`review_id`	NOT NULL	NOT NULL,
	`recommendatoin`	VARCHAR(255)	NULL,
	`description`	NOT NULL	NULL,
	`reply`	NOT NULL	NULL,
	`rating`	NOT NULL	NULL,
	`facility_id`	NOT NULL	NOT NULL,
	`user_id`	NOT NULL	NOT NULL,
	`report_id`	NOT NULL	NOT NULL,
	`created_at`	NOT NULL	NULL,
	`updated_at`	NOT NULL	NULL
);

CREATE TABLE `report` (
	`report_id`	NOT NULL	NOT NULL,
	`reson`	NOT NULL	NULL,
	`handled_at`	NOT NULL	NULL,
	`status`	NOTNULL	NULL,
	`user_id`	NOT NULL	NOT NULL
);

CREATE TABLE `report_count` (
	`report_id`	NOT NULL	NOT NULL,
	`facility_id`	NULL	NOT NULL,
	`board_id`	NULL	NOT NULL,
	`comment_id`	NULL	NOT NULL,
	`review_id`	NULL	NOT NULL
);

CREATE TABLE `total_report` (
	`report2_id`	NOT NULL	NOT NULL,
	`usage_rate`	NOT NULL	NULL,
	`popular_time`	NOT NULL	NULL,
	`popular_facility`	NOT NULL	NULL,
	`cancel_rate`	NOT NULL	NULL,
	`total_revenue`	NOT NULL	NULL,
	`report_date`	NOTNULL	NULL,
	`resv_id`	NOT NULL	NOT NULL,
	`facility_id`	NOT NULL	NOT NULL
);

CREATE TABLE `qna_comment` (
	`comment_id`	NOTNULL	NOT NULL,
	`content`	NOTNULL	NULL,
	`mod_day`	NOT NULL	NULL,
	`regis_day`	NOT NULL	NULL,
	`is_deleted`	NOTNULL	NULL,
	`qna_id`	NOT NULL	NOT NULL,
	`user_id`	NOT NULL	NOT NULL
);

CREATE TABLE `customer_profile` (
	`user_id`	NOT NULL	NOT NULL,
	`nickname`	NOT NULL	NULL,
	`gender`	NOTNULL	NULL,
	`birth_date`	NOTNULL	NULL,
	`profile_image`	NOT NULL	NULL,
	`notification_setting`	NOTNULL	NULL
);

CREATE TABLE `recruit` (
	`recruit_id`	NOT NULL	NOT NULL,
	`recruiting_num`	NOTNULL	NULL,
	`board_id`	NOT NULL	NOT NULL
);

CREATE TABLE `user` (
	`user_id`	NOTNULL	NOT NULL,
	`role_code`	NOTNULL	NULL,
	`username`	NOTNULL	NULL,
	`password`	NOTNULL	NULL,
	`email`	NOTNULL	NULL,
	`phone`	NOTNULL	NULL,
	`status`	NOTNULL	NULL,
	`created_at`	NOTNULL	NULL,
	`updated_at`	NULL	NULL
);

CREATE TABLE `facility` (
	`facility_id`	NOT NULL	NOT NULL,
	`type`	NOT NULL	NULL,
	`name`	NOT NULL	NULL,
	`capacity`	NOT NULL	NULL,
	`description`	NULL	NULL,
	`status`	NOT NULL	NULL,
	`address`	NOT NULL	NULL,
	`is_reservable`	NOT NULL	NULL,
	`region_id`	NOT NULL	NOT NULL,
	`created_at`	NOTNULL	NULL,
	`updated_at`	NOTNULL	NULL,
	`category_id`	NOT NULL	NOT NULL,
	`report_id`	NOTNULL	NOT NULL
);

CREATE TABLE `recruit_appliance` (
	`apply_id`	NOT NULL	NOT NULL,
	`apply_date`	NOT NULL	NULL,
	`is_canceled`	NOTNULL	NULL,
	`is_accepted`	NOTNULL	NULL,
	`recruit_id`	NOT NULL	NOT NULL,
	`user_id`	NOT NULL	NOT NULL
);

CREATE TABLE `reservation` (
	`resv_id`	NOT NULL	NOT NULL,
	`facility_id2`	NOT NULL	NOT NULL,
	`resv_confirm`	NOT NULL	NULL,
	`resv_modify`	NULL	NULL,
	`resv_fixed`	VARCHAR(255)	NULL,
	`resv_cancel`	NULL	NULL,
	`resv_notice`	VARCHAR(255)	NULL,
	`search_id`	NOT NULL	NULL,
	`cancel_approval`	VARCHAR(255)	NULL,
	`cancel_rejection`	VARCHAR(255)	NULL,
	`user_id`	NOTNULL	NOT NULL
);

CREATE TABLE `board` (
	`board_id`	NOT NULL	NOT NULL,
	`board_type`	NOT NULL	NULL,
	`title`	NOT NULL	NULL,
	`content`	NOTNULL	NULL,
	`view_count`	NOT NULL	NULL,
	`regis_date`	NOT NULL	NULL,
	`mod_date`	NOT NULL	NULL,
	`is_deleted`	NOTNULL	NULL,
	`user_id`	NOT NULL	NOT NULL,
	`category_id`	NOT NULL	NOT NULL
);

CREATE TABLE `region` (
	`region_id`	NOT NULL	NOT NULL,
	`name`	NOT NULL	NULL
);

CREATE TABLE `qna` (
	`qna_id`	NOT NULL	NOT NULL,
	`board_id`	NOT NULL	NOT NULL,
	`is_public`	NOTNULL	NULL
);

CREATE TABLE `comment` (
	`comment_id`	NOT NULL	NOT NULL,
	`content`	NOT NULL	NULL,
	`regis_day`	NOT NULL	NULL,
	`mod_day`	NOT NULL	NULL,
	`is_deleted`	NOTNULL	NULL,
	`post_id`	NULL	NOT NULL,
	`recruit_id`	NULL	NOT NULL
);

ALTER TABLE `post` ADD CONSTRAINT `PK_POST` PRIMARY KEY (
	`post_id`
);

ALTER TABLE `facility_images` ADD CONSTRAINT `PK_FACILITY_IMAGES` PRIMARY KEY (
	`image_id`
);

ALTER TABLE `sports_category` ADD CONSTRAINT `PK_SPORTS_CATEGORY` PRIMARY KEY (
	`category_id`
);

ALTER TABLE `facility_business_hours` ADD CONSTRAINT `PK_FACILITY_BUSINESS_HOURS` PRIMARY KEY (
	`business_hour_id`
);

ALTER TABLE `review_recommend` ADD CONSTRAINT `PK_REVIEW_RECOMMEND` PRIMARY KEY (
	`like_id`,
	`review_id`,
	`user_id`
);

ALTER TABLE `post_like` ADD CONSTRAINT `PK_POST_LIKE` PRIMARY KEY (
	`like_id`
);

ALTER TABLE `product_search` ADD CONSTRAINT `PK_PRODUCT_SEARCH` PRIMARY KEY (
	`search_id`
);

ALTER TABLE `host_profile` ADD CONSTRAINT `PK_HOST_PROFILE` PRIMARY KEY (
	`user_id`
);

ALTER TABLE `review` ADD CONSTRAINT `PK_REVIEW` PRIMARY KEY (
	`review_id`
);

ALTER TABLE `report` ADD CONSTRAINT `PK_REPORT` PRIMARY KEY (
	`report_id`
);

ALTER TABLE `report_count` ADD CONSTRAINT `PK_REPORT_COUNT` PRIMARY KEY (
	`report_id`
);

ALTER TABLE `total_report` ADD CONSTRAINT `PK_TOTAL_REPORT` PRIMARY KEY (
	`report2_id`
);

ALTER TABLE `qna_comment` ADD CONSTRAINT `PK_QNA_COMMENT` PRIMARY KEY (
	`comment_id`
);

ALTER TABLE `customer_profile` ADD CONSTRAINT `PK_CUSTOMER_PROFILE` PRIMARY KEY (
	`user_id`
);

ALTER TABLE `recruit` ADD CONSTRAINT `PK_RECRUIT` PRIMARY KEY (
	`recruit_id`
);

ALTER TABLE `user` ADD CONSTRAINT `PK_USER` PRIMARY KEY (
	`user_id`
);

ALTER TABLE `facility` ADD CONSTRAINT `PK_FACILITY` PRIMARY KEY (
	`facility_id`
);

ALTER TABLE `recruit_appliance` ADD CONSTRAINT `PK_RECRUIT_APPLIANCE` PRIMARY KEY (
	`apply_id`
);

ALTER TABLE `reservation` ADD CONSTRAINT `PK_RESERVATION` PRIMARY KEY (
	`resv_id`,
	`facility_id2`
);

ALTER TABLE `board` ADD CONSTRAINT `PK_BOARD` PRIMARY KEY (
	`board_id`
);

ALTER TABLE `region` ADD CONSTRAINT `PK_REGION` PRIMARY KEY (
	`region_id`
);

ALTER TABLE `qna` ADD CONSTRAINT `PK_QNA` PRIMARY KEY (
	`qna_id`
);

ALTER TABLE `comment` ADD CONSTRAINT `PK_COMMENT` PRIMARY KEY (
	`comment_id`
);

ALTER TABLE `review_recommend` ADD CONSTRAINT `FK_review_TO_review_recommend_1` FOREIGN KEY (
	`review_id`
)
REFERENCES `review` (
	`review_id`
);

ALTER TABLE `review_recommend` ADD CONSTRAINT `FK_user_TO_review_recommend_1` FOREIGN KEY (
	`user_id`
)
REFERENCES `user` (
	`user_id`
);

ALTER TABLE `host_profile` ADD CONSTRAINT `FK_user_TO_host_profile_1` FOREIGN KEY (
	`user_id`
)
REFERENCES `user` (
	`user_id`
);

ALTER TABLE `report_count` ADD CONSTRAINT `FK_report_TO_report_count_1` FOREIGN KEY (
	`report_id`
)
REFERENCES `report` (
	`report_id`
);

ALTER TABLE `customer_profile` ADD CONSTRAINT `FK_user_TO_customer_profile_1` FOREIGN KEY (
	`user_id`
)
REFERENCES `user` (
	`user_id`
);

ALTER TABLE `reservation` ADD CONSTRAINT `FK_facility_TO_reservation_1` FOREIGN KEY (
	`facility_id2`
)
REFERENCES `facility` (
	`facility_id`
);

