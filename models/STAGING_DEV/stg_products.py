def model (dbt,session):
    customers_df = dbt.source("raw_qwt","products")
    return customers_df