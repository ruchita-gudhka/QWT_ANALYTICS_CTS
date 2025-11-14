def model(dbt,session):
    customer_df=dbt.source ("raw_qwt" , "customers")
    return customer_df