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

use employeedb;

select *
from employee;

-- Q1.
select EMP_ID, EMP_NAME, PHONE, HIRE_DATE, ENT_YN
from employee
where
    PHONE like '%2' and
    ENT_YN like 'N'
order by HIRE_DATE desc
limit 0,3;

-- Q2.
select e.EMP_NAME, j.JOB_NAME, e.SALARY, e.EMP_ID, e.EMAIL, e.PHONE, e.HIRE_DATE
from 
    employee e join job j
    on(e.JOB_CODE = j.JOB_CODE)
where
    j.JOB_NAME like '대리'
order by
    SALARY desc;
