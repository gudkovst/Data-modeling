-- Вывести минимальную зарплату для каждого отдела
SELECT distinct DEPARTMENT_ID, MIN(SALARY) OVER (PARTITION BY DEPARTMENT_ID) AS MINSALARY
FROM EMPLOYEES
ORDER BY DEPARTMENT_ID

-- OVER задаёт окно для вычисления агрегатных функций (какие строки использовать для вычисления)
-- OVER () - окном является вся таблица
-- OVER (PARTITION BY DEPARTMENT_ID) - окном является отдел - будет вычислено для каждого отдела
-- OVER (ORDER BY date) - накопительный итог (от начала до текущей строки)

-- В отличие от GROUP BY, который объединяет множество строк в одну итоговую строку, 
-- PARTITION BY сохраняет каждую исходную строку и просто ограничивает «окно», в рамках которого считаются агрегатные функции


-- Для каждого сотрудника вывести, сколько денег тратилось на зарплаты до момента его приёма (сумму окладов всех, кто принят раньше него)
SELECT hire_date, employee_id, last_name, salary, SUM(salary) OVER (ORDER BY hire_date) AS running_payroll
FROM EMPLOYEES
ORDER BY hire_date


-- Выбрать менеджера (работника, у которого в подчинении есть хотя бы один человек), имеющего наименьший стаж. 
-- Если таких менеджеров несколько, вывести всех.
with managers as (
	SELECT e2.employee_id, e2.last_name, e2.hire_date
	FROM EMPLOYEES e1 join EMPLOYEES e2 on e1.manager_id = e2.employee_id)

select *
from managers
where hire_date = (select max(hire_date) from managers)


-- Вывести имена сотрудников и количество работников с таким именем
SELECT last_name, count(*)
FROM EMPLOYEES
GROUP BY last_name
HAVING count(*) > 1


-- Вывести сотрудников, имеющих однофамильцев.
SELECT EMPLOYEE_ID, LAST_NAME
FROM EMPLOYEES
WHERE LAST_NAME IN (
		SELECT LAST_NAME
		FROM (SELECT LAST_NAME, COUNT(*)
				FROM EMPLOYEES
				GROUP BY LAST_NAME
				HAVING COUNT(*) > 1
			)
	)


-- Выбрать сотрудников, имеющих оклад, равный минимальному окладу подразделения, где они работают. 
-- Исключить из выборки сотрудников, которые не приписаны ни к какому подразделению.

-- Вариант 1
SELECT LAST_NAME, SALARY, DEPARTMENT_ID, MINSALINDEP
FROM EMPLOYEES JOIN (
				SELECT DEPARTMENT_ID, MIN(SALARY) AS MINSALINDEP
				FROM EMPLOYEES
				GROUP BY DEPARTMENT_ID
			) USING (DEPARTMENT_ID)
WHERE SALARY = MINSALINDEP

-- Вариант 2
SELECT LAST_NAME, SALARY, DEPARTMENT_ID
FROM EMPLOYEES
WHERE (DEPARTMENT_ID, SALARY) IN (
		SELECT DEPARTMENT_ID, MIN(SALARY) AS MINSALINDEP
		FROM EMPLOYEES
		GROUP BY DEPARTMENT_ID
		)

-- Вариант 3
SELECT LAST_NAME, SALARY, DEPARTMENT_ID
FROM (SELECT RANK() OVER (PARTITION BY DEPARTMENT_ID
							ORDER BY SALARY
			) AS SALRANK, LAST_NAME, SALARY, DEPARTMENT_ID
		FROM EMPLOYEES
	)
WHERE SALRANK = 1 AND DEPARTMENT_ID IS NOT NULL

-- Вариант 4
SELECT A.LAST_NAME, A.SALARY, A.DEPARTMENT_ID
FROM (SELECT LAST_NAME, SALARY, DEPARTMENT_ID, MIN(SALARY) OVER (
												PARTITION BY DEPARTMENT_ID
												) AS MINSALARY
		FROM EMPLOYEES
		WHERE DEPARTMENT_ID IS NOT NULL
	) AS A
WHERE A.SALARY = A.MINSALARY
ORDER BY DEPARTMENT_ID, SALARY, LAST_NAME
