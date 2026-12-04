
SELECT COUNT(*) AS total_sessions,
	   COUNT(*) FILTER(WHERE "Revenue"= True) AS Purchases
FROM public.online_shopping;

SELECT 100*COUNT(*) FILTER(WHERE "Revenue"= TRUE)/ COUNT(*) AS Purchase_rate 
FROM public.online_shopping; 						-- 15%

SELECT "VisitorType" ,100*COUNT(*) FILTER(WHERE "Revenue"= TRUE)/ COUNT(*) AS Purchase_rate 
FROM public.online_shopping 
GROUP BY "VisitorType" 
ORDER BY Purchase_rate DESC;			--new:24/other:18/return:13

SELECT "Weekend", 100*COUNT(*) FILTER(WHERE "Revenue"= TRUE)/ COUNT(*) AS Purchase_rate 
FROM public.online_shopping
GROUP BY "Weekend"
ORDER BY Purchase_rate;					--false:14%
										--true:17%


SELECT "Month",COUNT(*) AS sessions			--may:3364
FROM public.online_shopping					--feb:184
GROUP BY "Month"
ORDER BY "sessions" DESC;


SELECT "Revenue", AVG("ProductRelated") AS Product_Realted, AVG("PageValues") AS Pages_Values,
AVG("BounceRates") AS Bounce_Rates, AVG("ExitRates") AS Exit_Rates
FROM public.online_shopping
GROUP BY "Revenue";







