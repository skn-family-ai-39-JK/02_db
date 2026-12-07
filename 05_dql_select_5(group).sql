/*
그룹 함수
-   그룹의 통계를 반환하는 함수
-   sum(), avg(), max(), min(),  count()
*/

-- sum(컬럼명)
-- - 지정된 컬럼에서 null이 아닌 컬럼 값의 합을 반환
use menudb;

-- 모든 메뉴 가격의 합
select sum(menu_price)
from tbl_menu; -- 228500

-- 카테고리 코드가 10인 메뉴의 가격 합
select * from tbl_menu;

select sum(menu_price)
from tbl_menu
where category_code = 10; -- 36000

-- avg(컬럼명)
-- - 지정된 컬럼에서 null이 아닌 컬럼 값의 평균을 반환

-- 모든 메뉴 평균 가격 구하기
select avg(menu_price)
from tbl_menu; -- 10880.9524

-- category_code가 10번인 메뉴의 평균 가격 구하기
select avg(menu_price)
from tbl_menu
where category_code = 10; -- 6000.0000


-- max(컬럼명), min(컬럼명)
-- - 지정된 컬럼에서 null이 아닌 컬럼 값의 최대/최소 값을 반환
-- - 숫자 외에 문자, 날짜도 최대/최소 비교 가능

-- 메뉴 가격 최대 값, 최소 값
select max(menu_price), min(menu_price)
from tbl_menu;

-- 메뉴명 오름 차순 정령 시 제일 앞/뒤에 있는 메뉴명 조회
select min(menu_name), max(menu_name)
from tbl_menu;


/*
# count(* | 컬럼명) : 행의 개수를 조회

# count(*) : 모든 행(null 포함) 개수
# count(컬럼명) : 지정된 컬럼 값 중 null인 컬럼을 제외한 행의 개수
*/

-- 카테고리 테이블에서
-- 전체 카테고리 수, 상위 카테고리가 존재하느 카테고리 수

select 
    count(*),                   -- 전체 행의 개수
    count(ref_category_code)    -- 지정된 컬럼에서 null 제외 행 개수
from tbl_category;

/*
[그룹 함수 주의 사항]
- 그룹함수(컬럼명) 형태로 사용되는 경우
- 해당 select 절에는 그룹함수를 제외한 다른 컬럼명은 작성 불가
    --> 해결 방법 :group by 사용
*/

select sum(menu_price), count(menu_price), max(menu_name), menu_name
from tbl_menu;

/* [SELECT 구문 해석 순서]
    select 컬럼명 (5)  -- 필수
    from 테이블 (1)  -- 필수
    where 조건절(필터링) (2)
    group by 그룹핑 (3)
    having 조건절(그룹핑에 대해 필터링) (4)
    order by 정렬기준 (6)
    limit 행수제한 (7)
*/

/*
# [group by 절]
# - 지정된 컬럼 값이 일치하는 행을 그룹화(grouping) 시키는 구문
*/

select * from tbl_category;

-- ref_category_code로 그룹화

select 
    ref_category_code "그룹 이름",
    count(*) "그룹 별 행의 개수",
    max(ref_category_code) "그룹 별 참조코드 최대값",
    min(ref_category_code) "그룹 별 참조코드 최솟값"
from tbl_category
group by ref_category_code;

-- 메뉴 테이블을 category_code 별로 그룹화하여
-- count(), sum(), avg(), max(), min() 확인하기

select 
    category_code,
    count(*) "그룹 별 행의 개수",
    sum(menu_price) "같은 카테고리 메뉴 금액 합",
    avg(menu_price) "같은 카테고리 메뉴 금액 평균",
    max(menu_price) "같은 카테고리 메뉴 금액 최대값",
    min(menu_price) "같은 카테고리 메뉴 금액 최소값"
from tbl_menu
group by category_code;

select * from tbl_menu;

/* 그룹 내 하위 그룹 구성
    ->  group by 절에 컬럼몀을 순차적으로 작성하면
        앞 그룹에 대한 하위 그룹이 생성 된다
 */

select
    category_code "상위 그룹",
    orderable_status "하위 그룹",
    count(*) "하위 그룹 행의 개수"
from tbl_menu
group by category_code, orderable_status
order by category_code asc;

/*
### where + group by : 필터링된 행 중 컬럼값이 같은 행 그룹화
# - where: 지정된 테이블에서 행을 필터링
# - group by: 컬럼 값이 같은 행을 그룹화
*/

-- # 메뉴 테이블에서 카테고리별 개수, 합계를 구하기
-- # 단, 메뉴 가격이 10000원 이상인 메뉴만
select 
    category_code "카테고리",
    count(category_code) "카테고리별 개수",
    sum(menu_price) "카테고리별 가격 합계"
from tbl_menu
where menu_price >= 10000
group by category_code;

/*
# 메뉴 테이블에서
# 주문이 가능한 메뉴 중 카테고리 코드가 4,10인 메뉴의
# 카테고리별 개수 조회
*/

select
    m.category_code,
    c.category_name,
    count(*)
from tbl_menu m join tbl_category c
    on(m.category_code = c.category_code)
where 
    m.orderable_status like 'Y'
    and m.category_code in(4, 10)
group by m.category_code; -- 이건 MySQL 기능으로 자동으로 c.category_name 이 그룹바이 된거


/*
    (존나게 중요) group by절에 작성된 컬럼명만
    select절에 그룹 이름으로 사용 할 수 있다!!!
*/
-- 조회 결과를 카테고리명으로 하고 싶은 경우
select
    m.category_code,
    c.category_name,
    count(*)
from tbl_menu m join tbl_category c
    on(m.category_code = c.category_code)
where 
    m.orderable_status like 'Y'
    and m.category_code in(4, 10)
group by 
    m.category_code, c.category_name;



/*
# [having 절]
# - group by를 통해 만들어진 그룹에 대한 조건을 작성하는 구문
# - having 절 작성 시 항상 그룹함수가 포함된다

# 메뉴 테이블에서
# 카테고리 별 메뉴 개수가 2개 이상인 카테고리의
# 카테고리 번호, 개수 출력
*/


/* [SELECT 구문 해석 순서]
    select 컬럼명 (5)  -- 필수
    from 테이블 (1)  -- 필수
    where 조건절(필터링) (2)
    group by 그룹핑 (3)
    having 조건절(그룹핑에 대해 필터링) (4)
    order by 정렬기준 (6)
    limit 행수제한 (7)
*/


-- # 메뉴 테이블에서
-- # 카테고리 별 메뉴 개수가 2개 이상인 카테고리의
-- # 카테고리 번호, 개수 출력
select category_code, count(*)
from tbl_menu
group by category_code
having
    count(*) >= 2;

/*
# 카테고리 테이블에서
# 부모 카테고리(ref_category_code) 별로 개수 3개 이상인
# 부모 카테고리 번호, 개수 조회
# 부모 카테고리 오름 차순으로 조회
*/
select 
    ref_category_code, count(*)
from 
    tbl_category
group by 
    ref_category_code
having 
    count(*) >= 3
order by 
    ref_category_code asc;


-- 위 쿼리 결과에서 null 제외 - 1
select 
    ref_category_code, count(*)
from 
    tbl_category
where
    ref_category_code is NOT NULL
group by 
    ref_category_code
having 
    count(*) >= 3
order by 
    ref_category_code asc;

-- 위 쿼리 결과에서 null 제외 - 2
select 
    ref_category_code, count(*)
from 
    tbl_category
group by 
    ref_category_code
having 
    ref_category_code is not null and -- where에서 하는게 더 효과적
    count(*) >= 3
order by 
    ref_category_code asc;

-- 조회 결과 중 1행만 보기
select                              -- 5
    ref_category_code, count(*)
from                                -- 1
    tbl_category
where                               -- 2
    ref_category_code is NOT NULL
group by                            -- 3
    ref_category_code
having                              -- 4
    count(*) >= 3
order by                            -- 6
    ref_category_code asc
limit 1;                            -- 7