Итоговое задание на примере датасета smartphone_cleaned_v5.csv

Создаем подкаталоги слоев данных (staging, intermediate, marts) и несколько моделей в них.
Добавляем описания моделей и полей, а также немного базовых тестов.

Результаты запуска:

dbt seed -s smartphone_cleaned_v5
1 of 1 OK loaded seed file public.smartphone_cleaned_v5 ........................ [INSERT 980 in 1.89s]

dbt run
22:32:09  Concurrency: 4 threads (target='dev')
22:32:09  
22:32:09  1 of 5 START sql view model smartphones.stg__smartphones ....................... [RUN]
22:32:09  1 of 5 OK created sql view model smartphones.stg__smartphones .................. [CREATE VIEW in 0.08s]
22:32:09  2 of 5 START sql table model smartphones.int__smartphones_brands ............... [RUN]
22:32:09  3 of 5 START sql table model smartphones.int__smartphones_combination .......... [RUN]
22:32:10  2 of 5 OK created sql table model smartphones.int__smartphones_brands .......... [SELECT 46 in 0.06s]
22:32:10  3 of 5 OK created sql table model smartphones.int__smartphones_combination ..... [SELECT 262 in 0.07s]
22:32:10  4 of 5 START sql table model smartphones.mart__top10_processor_battery ......... [RUN]
22:32:10  5 of 5 START sql table model smartphones.mart__top10_processor_count ........... [RUN]
22:32:10  4 of 5 OK created sql table model smartphones.mart__top10_processor_battery .... [SELECT 10 in 0.04s]
22:32:10  5 of 5 OK created sql table model smartphones.mart__top10_processor_count ...... [SELECT 10 in 0.04s]
22:32:10  
22:32:10  Finished running 4 table models, 1 view model in 0 hours 0 minutes and 0.35 seconds (0.35s).
22:32:10  
22:32:10  Completed successfully
22:32:10  
22:32:10  Done. PASS=5 WARN=0 ERROR=0 SKIP=0 NO-OP=0 TOTAL=5

dbt test
22:33:33  1 of 20 START test dbt_expectations_expect_column_values_to_be_between_int__smartphones_combination_combination_count__1  [RUN]
22:33:33  2 of 20 START test dbt_expectations_expect_column_values_to_be_between_stg__smartphones_price__1000000__0  [RUN]
22:33:33  3 of 20 START test dbt_expectations_source_expect_column_values_to_be_between_kaggle_smartphone_cleaned_v5_price__1000000__0  [RUN]
22:33:33  4 of 20 START test dbt_expectations_source_expect_column_values_to_be_between_kaggle_smartphone_cleaned_v5_rating__100__0  [RUN]
22:33:33  1 of 20 PASS dbt_expectations_expect_column_values_to_be_between_int__smartphones_combination_combination_count__1  [PASS in 0.06s]
22:33:33  4 of 20 PASS dbt_expectations_source_expect_column_values_to_be_between_kaggle_smartphone_cleaned_v5_rating__100__0  [PASS in 0.06s]
22:33:33  2 of 20 PASS dbt_expectations_expect_column_values_to_be_between_stg__smartphones_price__1000000__0  [PASS in 0.06s]
22:33:33  5 of 20 START test not_null_int__smartphones_brands_brand_name ................. [RUN]
22:33:33  6 of 20 START test not_null_int__smartphones_combination_battery_capacity ...... [RUN]
22:33:33  7 of 20 START test not_null_int__smartphones_combination_combination_count ..... [RUN]
22:33:33  3 of 20 PASS dbt_expectations_source_expect_column_values_to_be_between_kaggle_smartphone_cleaned_v5_price__1000000__0  [PASS in 0.08s]
22:33:33  8 of 20 START test not_null_int__smartphones_combination_num_cores ............. [RUN]
22:33:33  6 of 20 PASS not_null_int__smartphones_combination_battery_capacity ............ [PASS in 0.04s]
22:33:33  5 of 20 PASS not_null_int__smartphones_brands_brand_name ....................... [PASS in 0.04s]
22:33:33  7 of 20 PASS not_null_int__smartphones_combination_combination_count ........... [PASS in 0.04s]
22:33:33  8 of 20 PASS not_null_int__smartphones_combination_num_cores ................... [PASS in 0.02s]
22:33:33  9 of 20 START test not_null_int__smartphones_combination_processor_brand ....... [RUN]
22:33:33  10 of 20 START test not_null_int__smartphones_combination_processor_speed ...... [RUN]
22:33:33  11 of 20 START test not_null_mart__top10_processor_battery_battery_capacity .... [RUN]
22:33:33  12 of 20 START test not_null_mart__top10_processor_battery_combination_count ... [RUN]
22:33:33  9 of 20 PASS not_null_int__smartphones_combination_processor_brand ............. [PASS in 0.03s]
22:33:33  13 of 20 START test not_null_mart__top10_processor_battery_processor_brand ..... [RUN]
22:33:33  10 of 20 PASS not_null_int__smartphones_combination_processor_speed ............ [PASS in 0.03s]
22:33:33  12 of 20 PASS not_null_mart__top10_processor_battery_combination_count ......... [PASS in 0.03s]
22:33:33  14 of 20 START test not_null_mart__top10_processor_count_processor_brand ....... [RUN]
22:33:33  15 of 20 START test not_null_stg__smartphones_brand_name ....................... [RUN]
22:33:33  11 of 20 PASS not_null_mart__top10_processor_battery_battery_capacity .......... [PASS in 0.05s]
22:33:33  16 of 20 START test not_null_stg__smartphones_model ............................ [RUN]
22:33:33  14 of 20 PASS not_null_mart__top10_processor_count_processor_brand ............. [PASS in 0.03s]
22:33:33  17 of 20 START test source_not_null_kaggle_smartphone_cleaned_v5_brand_name .... [RUN]
22:33:33  13 of 20 PASS not_null_mart__top10_processor_battery_processor_brand ........... [PASS in 0.05s]
22:33:33  15 of 20 PASS not_null_stg__smartphones_brand_name ............................. [PASS in 0.04s]
22:33:33  16 of 20 PASS not_null_stg__smartphones_model .................................. [PASS in 0.03s]
22:33:33  18 of 20 START test source_not_null_kaggle_smartphone_cleaned_v5_model ......... [RUN]
22:33:33  19 of 20 START test unique_int__smartphones_brands_brand_name .................. [RUN]
22:33:33  20 of 20 START test unique_mart__top10_processor_count_processor_brand ......... [RUN]
22:33:33  17 of 20 PASS source_not_null_kaggle_smartphone_cleaned_v5_brand_name .......... [PASS in 0.04s]
22:33:33  18 of 20 PASS source_not_null_kaggle_smartphone_cleaned_v5_model ............... [PASS in 0.03s]
22:33:33  19 of 20 PASS unique_int__smartphones_brands_brand_name ........................ [PASS in 0.04s]
22:33:33  20 of 20 PASS unique_mart__top10_processor_count_processor_brand ............... [PASS in 0.04s]
22:33:33  
22:33:33  Finished running 20 data tests in 0 hours 0 minutes and 0.34 seconds (0.34s).
22:33:33  
22:33:33  Completed successfully
22:33:33  
22:33:33  Done. PASS=20 WARN=0 ERROR=0 SKIP=0 NO-OP=0 TOTAL=20