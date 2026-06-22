#Exploratory Data Analysis

Select *
From layoffs_staging3;

Select max(total_laid_off), max(percentage_laid_off)
From layoffs_staging3;

Select *
From layoffs_staging3
Where percentage_laid_off = 1
order by funds_raised_millions Desc;

Select Company, Sum(total_laid_off)
From layoffs_staging3
group by company
order by 2 Desc;

select Min(`date`), Max(`date`)
From layoffs_staging3;

Select industry, Sum(total_laid_off)
From layoffs_staging3
group by industry
order by 2 Desc;

Select year(`Date`), Sum(total_laid_off)
From layoffs_staging3
group by year(`Date`)
order by 2 Desc;

Select substring(`Date`,1,7) As Month, Sum(total_laid_off)
From layoffs_staging3
Where substring(`Date`,1,7) is not Null
group by `Month`
order by 1 asc;

with rolling_total as
(
Select substring(`Date`,1,7) As Month, Sum(total_laid_off) as Total_Off
From layoffs_staging3
Where substring(`Date`,1,7) is not Null
group by `Month`
order by 1 asc
) 
Select `Month`, Total_Off,
sum(Total_Off) Over(order by `Month`) as sum_of_Month
From Rolling_Total;

Select Company,Year(`Date`), Sum(total_laid_off)
From layoffs_staging3
group by company, year(`Date`)
order by 3 Desc;

With Company_year ( Company, Years, total_laid_off) as 
(
Select Company,Year(`Date`), Sum(total_laid_off)
From layoffs_staging3
group by company, year(`Date`)
), Company_year_Rank As
(select *, dense_rank () over( partition by Years order by total_laid_off Desc) As `Rank`
From Company_year
Where Years is not null)
Select *
From Company_year_Rank
Where `Rank` <= 5
;

select * 
From layoffs_staging3;


Select industry,Year(`Date`), Sum(total_laid_off), sum(funds_raised_millions)
From layoffs_staging3
group by industry, year(`Date`)
#order by 4 Desc
;

with Industry ( industry, Years, Total_Laid_Off, Funds_Raised_Millions) As
(Select industry,Year(`Date`), Sum(total_laid_off), sum(funds_raised_millions)
From layoffs_staging3
group by industry, year(`Date`)
),
Ranked as (
select *,
 DENSE_RANK() Over ( 
 Partition By Years 
 Order by total_laid_off desc, funds_raised_millions desc
 ) As Ranking 
 From industry
 Where years + funds_raised_millions is not Null
)
Select * 
From Ranked
Where Ranking <= 5
; 


