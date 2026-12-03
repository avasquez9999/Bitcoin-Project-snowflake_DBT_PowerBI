from snowflake.snowpark.functions import col, table_function


def model(dbt, session):

    dbt.config(materialized="table")

    df = dbt.ref("stg_btc")

    flatten = table_function("flatten")

    df_exploded = df.join_table_function(
        flatten(col("OUTPUTS"))
    )

    df_final = df_exploded.select(
        *[col(c) for c in df.columns if c != "OUTPUTS"],
        col("VALUE")["address"].cast("string").alias("ADDRESS"),
        col("VALUE")["value"].cast("float").alias("VALUE")
    )

    df_final = df_final.filter(
        col("ADDRESS").is_not_null()
    )

    return df_final