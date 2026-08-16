library(EcoR)
help(package="EcoR")
data(esg_data)

#After loading the inbuilt sample ESG Data into the environment, below is the
#demonstration of get_peer_benchmark function of EcoR package.


#===============================================================================
# get_peer_benchmark
#===============================================================================

#Peer benchmarking of Company_1 based on historical performance in input features
#ESG_Overall nd CarbonEmissions to find top 5 peers/competitors based on Kmeans clustering.

result1 <- get_peer_benchmarks(esg_data, 
                               target_entity = "Company_1", 
                               features = c("ESG_Overall","CarbonEmissions"), 
                               k_clusters = 5, 
                               n_peers = 5,
                               distance_metric = "euclidean")


#peer benchmarking of Company_1 based on performance (in single target year - 2020) 
#in input features Revenue and GrowthRate  to find top 4 peers/competitors based on 
#Kmeans clustering with classification into 6 clusters.

result2 <- get_peer_benchmarks(esg_data, 
                               target_entity = "Company_1", 
                               features = c("Revenue","GrowthRate"),
                               target_time = 2020,
                               n_peers = 4,
                               k_clusters = 6)

#Calling the peer summary from result1 for Comapny_1
result1$Ranked_Peers_Summary

#Printing initial 15-20th entries of historical data of peer companies
result1$Historical_Data[15:20,]

#Calling the peer summary from result1 for Comapny_1
result2$Ranked_Peers_Summary



#===============================================================================
# visualize_peer_divergence
#===============================================================================

#once the peer/competitors results are stored in result1 with peer historical data, 
#a related visualize_peer_divergence function is used to compare the performance of 
#competitors of Company_1 on the basis of comparison metrics like Revenue (Financial Metric)
#and EnergyConsumption (ESG metric) to see performance of Company_1
#in comparison to peer companies.

visualize_peer_divergence(result1, 
                          comparison_metrics = c("Revenue","EnergyConsumption"))

#similarly in result2 when peers are clustered based on a target year, the 
#visualize_peer_divergence function can be used to compare performance of peers in form
#of bargraph for chosen comparison_metric WaterUsage.

visualize_peer_divergence(result2, 
                          comparison_metrics = "WaterUsage")


#===============================================================================
#Initial industry clustering
#scoring should also be included in peer benchmarking
#normalizing comparison metrics
#commentary/inference for scoring to compare performance

#
#personas targeted - CFO, CSO

#===============================================================================
# analyze_esg_risk
#===============================================================================

#this next related function quantifies the probability that the target_entity underperforms
#on an ESG related metric from it's peers (peers found using clustering metric Revenue)

result3 <- analyze_esg_risk(esg_data, 
                 target_entity = "Company_1", 
                 risk_var = "ESG_Overall",
                 features = c("Revenue"))

#calling outputs from the result of analyze_esg_risk function
result3$Risk_Level
result3$Probability

#95% confidence interval for immediate near future ESG variable performance projection
result3$Confidence_Interval 

#Density plot of simulated risk distribution
result3$Plot


#some better narrative to explain this chart

#===============================================================================
# simulate_transition_path
#===============================================================================

#Simulate a Business-As-Usual trajectory based on historical performance in past 9 year
#strictly for Carbon Emissions and compare it against a pre-defined reduction pledge 
#of 50% reduction in GHG emissions by 2045 to find out the gap% in target and BAU annual drift.

simulate_transition_path(esg_data, 
                         target_company = "Company_7",
                         metric = "CarbonEmissions",
                         reduction_pct = 0.5,
                         target_year = 2045,
                         lookback_years = 9)


#function should give achievable target
#include baseline year for target
#include scope1, 2 and 3 data in package dummy data
#sector performance also highlighted for better comparison
#include commentary on exclusion of offsets from the package
#bifurcation of source of power



install.packages("EcoR_0.0.0.1.tar.gz", repos = NULL, type="source")




