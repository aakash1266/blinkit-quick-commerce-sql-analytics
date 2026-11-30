
select channel,count(campaign_id) as total_campaign_id, 
SUM(spend) as total_spend ,
SUM(revenue_generated) as total_revenue_generated,
ROUND((Sum(revenue_generated)/NULLIF(SUM(spend),0)),2) as return_on_ad_spend
FROM marketing_performance
GROUP by channel ;
