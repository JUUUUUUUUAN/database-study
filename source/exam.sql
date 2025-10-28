CREATE DATABASE exam;

use exam;

CREATE TABLE members (
	id INTEGER AUTO_INCREMENT, -- ID(자동 증가)
	name VARCHAR(50) NOT NULL, -- 회원명(NULL 불가)
	email VARCHAR(100) UNIQUE, -- 이메일(고유 값)
	phone_number CHAR(15), -- 전화번호
	membership_status VARCHAR(20) DEFAULT 'active', -- 회원 상태(기본값: active)
	PRIMARY KEY (id) -- 기본키 지정: id
);

CREATE TABLE library_staff (
	id INTEGER AUTO_INCREMENT, -- ID(자동 증가)
	name1 VARCHAR(50) NOT NULL, -- 직원명(NULL 불가)
	role VARCHAR(50) DEFAULT 'staff', -- 역할(기본값: staff)
	employment_date DATE NOT NULL, -- 고용 날짜(NULL 불가)
	salary INTEGER UNSIGNED CHECK (salary >= 0), -- 급여(음수 불가)
	PRIMARY KEY (id) -- 기본키 지정: id
);

-- members (회원)
INSERT INTO members (name, email, phone_number, membership_status)
VALUES
    ('홍길동', 'hong@example.com', '010-1111-2222', 'active'),
    ('김철수', 'kim@example.com', '010-2222-3333', 'active'),
    ('이영희', 'lee@example.com', '010-3333-4444', 'inactive');
    
-- library_staff (직원)
INSERT INTO library_staff (name1, role, employment_date, salary)
VALUES
    ('김철수', 'manager', '2020-01-10', 5000000), -- 회원과 이름 중복
    ('박영희', 'staff', '2021-03-15', 3000000);
    
    
SELECT * 
FROM members
JOIN library_staff;