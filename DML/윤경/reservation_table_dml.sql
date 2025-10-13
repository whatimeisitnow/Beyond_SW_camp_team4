-- 12) reservation (→ facility, users, product_search)
--     total_report가 resv_id만 참조할 수 있도록 보조 UNIQUE를 둔다.

-- resv_id: 1~50
-- facility_id2: 1~55 랜덤 ((NULL 가능))
-- resv_confirm: 'Y' (예약한 상태)
-- resv_modify: NOW() (예약 변경 시 현재 시간)
-- resv_fixed: NULL 
-- resv_cancel: 'N' (취소는 아직 안 했으니까)
-- resv_notice: 'Y' 또는 'N' 랜덤 (예약 알림)
-- search_id: 1~50 랜덤 (NULL 아님)
-- cancel_approval: 'Y' 또는 'N' 랜덤
-- cancel_rejection: 'Y' 또는 'N' 랜덤

INSERT INTO reservation (resv_id, facility_id2, resv_confirm, resv_modify, resv_fixed, resv_cancel, resv_notice, search_id, cancel_approval, cancel_rejection, user_id) VALUES
(1, 12, 'Y', NOW(), NULL, 'N', 'Y', 8, 'N', 'Y', 5),
(2, 7, 'Y', NOW(), NULL, 'N', 'N', 23, 'Y', 'N', 17),
(3, 34, 'Y', NOW(), NULL, 'N', 'Y', 2, 'N', 'N', 28),
(4, 18, 'Y', NOW(), NULL, 'N', 'N', 14, 'Y', 'N', 12),
(5, 50, 'Y', NOW(), NULL, 'N', 'Y', 47, 'N', 'N', 36),
(6, 5, 'Y', NOW(), NULL, 'N', 'N', 31, 'Y', 'N', 8),
(7, 42, 'Y', NOW(), NULL, 'N', 'Y', 16, 'N', 'Y', 21),
(8, 29, 'Y', NOW(), NULL, 'N', 'N', 3, 'Y', 'N', 44),
(9, 11, 'Y', NOW(), NULL, 'N', 'Y', 50, 'N', 'N', 10),
(10, 23, 'Y', NOW(), NULL, 'N', 'N', 12, 'Y', 'N', 7),
(11, 2, 'Y', NOW(), NULL, 'N', 'Y', 19, 'N', 'Y', 34),
(12, 36, 'Y', NOW(), NULL, 'N', 'N', 26, 'Y', 'N', 41),
(13, 48, 'Y', NOW(), NULL, 'N', 'Y', 9, 'N', 'N', 15),
(14, 14, 'Y', NOW(), NULL, 'N', 'N', 37, 'Y', 'N', 6),
(15, 21, 'Y', NOW(), NULL, 'N', 'Y', 1, 'N', 'N', 50),
(16, 39, 'Y', NOW(), NULL, 'N', 'N', 28, 'Y', 'N', 33),
(17, 8, 'Y', NOW(), NULL, 'N', 'Y', 5, 'N', 'Y', 11),
(18, 46, 'Y', NOW(), NULL, 'N', 'N', 44, 'Y', 'N', 2),
(19, 3, 'Y', NOW(), NULL, 'N', 'Y', 7, 'N', 'N', 25),
(20, 30, 'Y', NOW(), NULL, 'N', 'N', 21, 'Y', 'N', 18),
(21, 15, 'Y', NOW(), NULL, 'N', 'Y', 36, 'N', 'Y', 40),
(22, 6, 'Y', NOW(), NULL, 'N', 'N', 13, 'Y', 'N', 14),
(23, 44, 'Y', NOW(), NULL, 'N', 'Y', 32, 'N', 'N', 9),
(24, 9, 'Y', NOW(), NULL, 'N', 'N', 27, 'Y', 'N', 29),
(25, 1, 'Y', NOW(), NULL, 'N', 'Y', 41, 'N', 'Y', 19),
(26, 25, 'Y', NOW(), NULL, 'N', 'N', 22, 'Y', 'N', 38),
(27, 33, 'Y', NOW(), NULL, 'N', 'Y', 30, 'N', 'N', 16),
(28, 13, 'Y', NOW(), NULL, 'N', 'N', 45, 'Y', 'N', 47),
(29, 19, 'Y', NOW(), NULL, 'N', 'Y', 4, 'N', 'Y', 24),
(30, 41, 'Y', NOW(), NULL, 'N', 'N', 15, 'Y', 'N', 31),
(31, 28, 'Y', NOW(), NULL, 'N', 'Y', 11, 'N', 'N', 3),
(32, 16, 'Y', NOW(), NULL, 'N', 'N', 20, 'Y', 'N', 22),
(33, 38, 'Y', NOW(), NULL, 'N', 'Y', 35, 'N', 'Y', 49),
(34, 4, 'Y', NOW(), NULL, 'N', 'N', 18, 'Y', 'N', 13),
(35, 26, 'Y', NOW(), NULL, 'N', 'Y', 42, 'N', 'N', 46),
(36, 45, 'Y', NOW(), NULL, 'N', 'N', 29, 'Y', 'N', 39),
(37, 20, 'Y', NOW(), NULL, 'N', 'Y', 6, 'N', 'Y', 1),
(38, 32, 'Y', NOW(), NULL, 'N', 'N', 34, 'Y', 'N', 48),
(39, 17, 'Y', NOW(), NULL, 'N', 'Y', 10, 'N', 'N', 27),
(40, 31, 'Y', NOW(), NULL, 'N', 'N', 24, 'Y', 'N', 35),
(41, 22, 'Y', NOW(), NULL, 'N', 'Y', 46, 'N', 'Y', 26),
(42, 35, 'Y', NOW(), NULL, 'N', 'N', 39, 'Y', 'N', 20),
(43, 43, 'Y', NOW(), NULL, 'N', 'Y', 17, 'N', 'N', 32),
(44, 24, 'Y', NOW(), NULL, 'N', 'N', 49, 'Y', 'N', 37),
(45, 10, 'Y', NOW(), NULL, 'N', 'Y', 33, 'N', 'Y', 45),
(46, 40, 'Y', NOW(), NULL, 'N', 'N', 38, 'Y', 'N', 23),
(47, 27, 'Y', NOW(), NULL, 'N', 'Y', 26, 'N', 'N', 48),
(48, 49, 'Y', NOW(), NULL, 'N', 'N', 9, 'Y', 'N', 7),
(49, 47, 'Y', NOW(), NULL, 'N', 'Y', 43, 'N', 'Y', 30),
(50, 37, 'Y', NOW(), NULL, 'N', 'N', 12, 'Y', 'N', 14);
