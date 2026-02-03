select * from StudentsPerformance
-- 1. Display all records
select *
from StudentsPerformance

--2. Show gender, math_score, reading_score 
select gender, math_score, reading_score
from StudentsPerformance

-- 3. Students scoring more than 70 in math
select *
from StudentsPerformance
where math_score > 70


-- 4. Students scoring less than 50 in writing
select *
from StudentsPerformance
where writing_score < 50

-- 5. Students who completed test preparation course
select *
from StudentsPerformance
where test_preparation_course = 'completed'

-- 6. Female students scoring above 80 in reading
select *
from StudentsPerformance
where gender = 'female' and reading_score > 80 

-- 7. Students from race/ethnicity group A
select *
from StudentsPerformance
where race_ethnicity = 'group A'

-- 8. Sort students by math score descending
select *
from StudentsPerformance
order by math_score desc


-- 9. Top 5 students by highest reading score
select Top 5 *
from StudentsPerformance
order by reading_score desc


-- 10. Students scoring between 60 and 80 in math
select *
from StudentsPerformance
where math_score between 60 and 80 


-- 11. Average math score of all students
select AVG(math_score) as avg_math_score
from StudentsPerformance

-- 12. Average math score by gender
select gender, avg(math_score) as avg_math_score
from StudentsPerformance
group by gender


-- 13. Count students by race/ethnicity
select race_ethnicity, count(*) as student_count
from StudentsPerformance
group by race_ethnicity

-- 14. Highest math score in each race/ethnicity
select race_ethnicity, MAX(math_score) as highest_math_score
from StudentsPerformance
group by race_ethnicity


select *
from StudentsPerformance

-- 15. Average reading score by parental education level
select parental_level_of_education, AVG(reading_score) as avg_reading_score
from StudentsPerformance
group by parental_level_of_education


-- 16. Count students who completed test preparation course
select count(*) as student_count
from StudentsPerformance
where test_preparation_course = 'completed'



select *
from StudentsPerformance 

-- 17. Average writing score for free/reduced lunch students
select lunch, avg(writing_score) as avg_writing_score
from StudentsPerformance 
group by lunch
order by avg_writing_score


-- 17. Average writing score for free/reduced lunch students
SELECT AVG(writing_score) AS avg_writing_score
FROM StudentsPerformance 
WHERE lunch = 'free/reduced';


select *
from StudentsPerformance 

-- 18. Gender-wise average scores
select gender, AVG(math_score) as avg_math_score,
	avg(reading_score) as avg_reading_score,
	avg(writing_score) as avg_writing_score
FROM StudentsPerformance 
group by gender

-- 19. Parental education levels with avg math score less 70

select *
from StudentsPerformance 

select parental_level_of_education, AVG(math_score) as avg_math_score
from StudentsPerformance 
group by parental_level_of_education 
having AVG(math_score)  < 70



-- 20. Race/ethnicity groups with more than 100 students
select race_ethnicity, count(*) as student_count
from StudentsPerformance 
group by race_ethnicity
having count(*) > 100


select *
from StudentsPerformance 

-- 21. Pass/Fail based on math score
select *,
	case
		when math_score > = 50 then 'Pass'
		else 'Fail'
	end as math_result
from StudentsPerformance 


-- 22. Students scoring above overall average in math
select *
from StudentsPerformance 
where math_score > (select AVG(math_score) from StudentsPerformance) 

-- 23. Rank students by math score
select *
from StudentsPerformance 

select *,
	rank() over (order by math_score desc) as math_rank
from StudentsPerformance 


-- 24. Top 3 students per gender by reading score
select *
	from(
		select *,
		ROW_NUMBER() over (
			partition by gender
				order by reading_score desc) as rn	
from StudentsPerformance 
) t 
where rn < = 3


-- 25. Total score for each student
select *, (math_score + reading_score + writing_score) as total_score
from StudentsPerformance 


-- 26. Average total score by test preparation status
select test_preparation_course,
	avg(reading_score + math_score + writing_score) as total_score
from StudentsPerformance 
group by test_preparation_course 



-- 27. Students scoring higher in writing than reading
select *
from StudentsPerformance 
where writing_score > reading_score

-- 28. Highest math scorer within each gender
select gender, MAX(math_score) as highest_math_score
from StudentsPerformance 
group by gender
order by MAX(math_score) desc

select *
	from(
		select *,
			rank() over (
				partition by gender
				order by math_score desc) as rank
from StudentsPerformance 
) t
where rank = 1







-- 29. Percentage score (out of 300)


SELECT *,
       (math_score + reading_score + writing_score) * 100.0 / 300 AS percentage_score
FROM StudentsPerformance 



-- 30. Second-highest math score


select max(math_score) as second_highest_math_score
from StudentsPerformance 
where math_score < (select max(math_score) from StudentsPerformance )
