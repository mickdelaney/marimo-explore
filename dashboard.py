import marimo

__generated_with = "0.14.17"
app = marimo.App(width="medium")


@app.cell
def _():
    import marimo as mo
    return (mo,)


@app.cell
def _():
    import os
    import sqlalchemy

    _password = os.environ.get("POSTGRES_PASSWORD", "secret12345")
    DATABASE_URL = f"postgresql://dag_user:{_password}@localhost:9432/dag"
    engine = sqlalchemy.create_engine(DATABASE_URL)
    return (engine,)


@app.cell
def _(dag, engine, mo, users):
    _df = mo.sql(
        f"""
        SELECT * FROM dag.users
        """,
        engine=engine
    )
    return


if __name__ == "__main__":
    app.run()
