/*

select 컬럼명 (5)  -- 필수
from 테이블 (1)  -- 필수
where 조건절(필터링) (2)
group by 그룹핑 (3)
having 조건절(그룹핑에 대해 필터링) (4)
order by 정렬기준 (6)
limit 행수제한 (7)
------ ; 세미콜론은 마지막 절에 붙이는듯----
# ======================================================
# order by 절
# - 조회 결과(ResultSet)의 정렬 순서를 지정하는 구문
# - 특정 컬럼을 기준으로 삼아서 오름차순(ASC), 내림차순(DESC) 지정
# - 기준으로 삼은 컬럼이 여러 개 존재하면 그룹화된 정렬이 수행된다.
*/

use menudb;

select *
from tbl_category;

select *
from tbl_menu;

-- Q1.
select category_code, category_name
from tbl_category
where ref_category_code IS NOT NULL
order by category_name desc;

-- Q2.
select menu_name, menu_price
from tbl_menu
where menu_name like '%밥%' and menu_price >= 20000 and menu_price < 30000;

-- Q3.
select *
from tbl_menu
where menu_name like '%김치%' or menu_price < 10000
order by
    menu_price asc,
    menu_name desc;

-- Q4.
-- select *
-- from tbl_menu
-- where 
--     category_code NOT in(8,9,10) and 
--     menu_price = 13000 and 
--     orderable_status NOT like 'N';

select *
from tbl_menu
where 
    category_code IS NOT NULL and 
    menu_price = 13000 and 
    orderable_status NOT like 'N'; 


use employeedb;

select *
from employee;

-- Q5.
select EMP_ID, EMP_NAME, DEPT_CODE
from employee
where DEPT_CODE IS NULL
order by EMP_ID desc;

-- Q6.
select EMP_ID, EMP_NAME, SALARY
from employee
where 
    EMP_NAME like '전%' and
    SALARY >= 2000000 and
    SALARY <+ 4000000
order by EMP_ID asc;

-- Q7.
select EMP_ID, EMP_NAME, DEPT_CODE, SALARY
from employee
where
    SALARY <= 2000000 or
    DEPT_CODE like 'D8'
order by
    SALARY asc,
    EMP_ID desc;

-- Q8.
select EMP_ID, EMP_NAME, DEPT_CODE, SALARY
from employee
where
    DEPT_CODE NOT in('D1', 'D5', 'D6') and
    SALARY >= 2400000 and
    SALARY <+ 4000000 and
    ENT_YN NOT like ('Y')
order by EMP_ID asc;

-- Q9.
select EMP_ID, EMP_NAME, DEPT_CODE, BONUS
from employee
where
    DEPT_CODE in('D5','D8') and
    BONUS is NOT NULL
order by 
    BONUS desc,
    EMP_ID asc;









