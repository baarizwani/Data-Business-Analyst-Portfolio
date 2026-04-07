/* 
1. My partner and I want to come by each of the stores in person and meet the managers. 
Please send over the managers’ names at each store, with the full address 
of each property (street address, district, city, and country please).  
*/ 
/*SELECT
STAFF.FIRST_NAME AS MANAGER_FIRST_NAME,
STAFF.LAST_NAME AS MANAGER_LAST_NAME,
ADDRESS.ADDRESS,
ADDRESS.DISTRICT,
CITY.CITY,
COUNTRY.COUNTRY

FROM STORE
LEFT JOIN STAFF ON STORE.MANAGER_STAFF_ID = STAFF.STAFF_ID
LEFT JOIN ADDRESS ON STORE.ADDRESS_ID = ADDRESS.ADDRESS_ID
LEFT JOIN CITY ON ADDRESS.CITY_ID = CITY.CITY_ID
LEFT JOIN COUNTRY ON CITY.COUNTRY_ID = COUNTRY.COUNTRY_ID
*/



	
/*
2.	I would like to get a better understanding of all of the inventory that would come along with the business. 
Please pull together a list of each inventory item you have stocked, including the store_id number, 
the inventory_id, the name of the film, the film’s rating, its rental rate and replacement cost. 
*/
/*SELECT
	STORE_ID,
	INVENTORY_ID,
	TITLE,
	RATING,
	RENTAL_RATE,
	REPLACEMENT_COST
FROM INVENTORY
	LEFT JOIN film
		ON INVENTORY.FILM_ID = FILM.FILM_ID
        */












/* 
3.	From the same list of films you just pulled, please roll that data up and provide a summary level overview 
of your inventory. We would like to know how many inventory items you have with each rating at each store. 
*/
/*SELECT
	STORE_ID,
	RATING,
	COUNT(INVENTORY_ID) AS INVENTORY_ITEMS
FROM INVENTORY
	LEFT JOIN film
		ON INVENTORY.FILM_ID = FILM.FILM_ID
GROUP BY 
	STORE_ID,
    RATING
*/










/* 
4. Similarly, we want to understand how diversified the inventory is in terms of replacement cost. We want to 
see how big of a hit it would be if a certain category of film became unpopular at a certain store.
We would like to see the number of films, as well as the average replacement cost, and total replacement cost, 
sliced by store and film category. 
*/ 
/*SELECT
STORE_ID,
CATEGORY.NAME AS CATEGORY,
COUNT(INVENTORY_ID) AS FILMS,
AVG(REPLACEMENT_COST) AS AVG_REPLACEMENT_COST,
SUM(REPLACEMENT_COST) AS SUM_REPLACEMENT_COST

FROM INVENTORY
LEFT JOIN FILM ON INVENTORY.FILM_ID = FILM.FILM_ID
LEFT JOIN FILM_CATEGORY ON FILM.FILM_ID = FILM_CATEGORY.FILM_ID
LEFT JOIN CATEGORY ON FILM_CATEGORY.CATEGORY_ID = CATEGORY.CATEGORY_ID

GROUP BY 
STORE_ID,
CATEGORY.NAME
*/






/*
5.	We want to make sure you folks have a good handle on who your customers are. Please provide a list 
of all customer names, which store they go to, whether or not they are currently active, 
and their full addresses – street address, city, and country. 
*/
/*SELECT
FIRST_NAME,
LAST_NAME,
STORE_ID,
ACTIVE AS ACTIVITY_STATUS,
ADDRESS AS STREET_NAME,
CITY,
COUNTRY

FROM CUSTOMER
LEFT JOIN ADDRESS ON CUSTOMER.ADDRESS_ID = ADDRESS.ADDRESS_ID
LEFT JOIN CITY ON ADDRESS.CITY_ID = CITY.CITY_ID
LEFT JOIN COUNTRY ON CITY.COUNTRY_ID = COUNTRY.COUNTRY_ID
*/











/*
6.	We would like to understand how much your customers are spending with you, and also to know 
who your most valuable customers are. Please pull together a list of customer names, their total 
lifetime rentals, and the sum of all payments you have collected from them. It would be great to 
see this ordered on total lifetime value, with the most valuable customers at the top of the list. 
*/

/*SELECT
CUSTOMER.FIRST_NAME,
CUSTOMER.LAST_NAME,
COUNT(RENTAL.RENTAL_ID) AS TOTAL_LIFETIME_RENTALS,
SUM(AMOUNT)AS SUM_OF_PAYMENTS
FROM CUSTOMER
LEFT JOIN RENTAL ON CUSTOMER.CUSTOMER_ID = RENTAL.CUSTOMER_ID
LEFT JOIN PAYMENT ON RENTAL.RENTAL_ID = PAYMENT.RENTAL_ID
GROUP BY FIRST_NAME,LAST_NAME
ORDER BY SUM(AMOUNT) DESC
*/










    
/*
7. My partner and I would like to get to know your board of advisors and any current investors.
Could you please provide a list of advisor and investor names in one table? 
Could you please note whether they are an investor or an advisor, and for the investors, 
it would be good to include which company they work with. 
*/
/*SELECT 
'INVESTOR' AS TYPE,
FIRST_NAME,
LAST_NAME,
COMPANY_NAME
FROM INVESTOR

UNION

SELECT
'ADVISOR' AS TYPE,
FIRST_NAME,
LAST_NAME,
null
FROM ADVISOR
*/






/*
8. We're interested in how well you have covered the most-awarded actors. 
Of all the actors with three types of awards, for what % of them do we carry a film?
And how about for actors with two types of awards? Same questions. 
Finally, how about actors with just one award? 
*/

SELECT
	CASE 
		WHEN ACTOR_AWARD.AWARDS = 'EMMY, OSCAR, TONY ' THEN '3 AWARDS'
        WHEN ACTOR_AWARD.AWARDS IN ('EMMY, OSCAR','EMMY, TONY', 'OSCAR, TONY') THEN '2 AWARDS'
		ELSE '1 AWARD'
	END AS NUMBER_OF_AWARDS, 
    AVG(CASE WHEN ACTOR_AWARD.ACTOR_ID IS NULL THEN 0 ELSE 1 END) AS PCT_W_ONE_FILM
	
FROM ACTOR_AWARD
	

GROUP BY 
	CASE 
		WHEN ACTOR_AWARD.AWARDS = 'EMMY, OSCAR, TONY ' THEN '3 AWARDS'
        WHEN ACTOR_AWARD.AWARDS IN ('EMMY, OSCAR','EMMY, TONY', 'OSCAR, TONY') THEN '2 AWARDS'
		ELSE '1 AWARD'
	END
