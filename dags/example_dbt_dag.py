from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.bash import BashOperator


default_args = {
    'owner': 'data_engineer',
    'depends_on_past': False,
    'start_date': datetime(2024, 1, 1),
    'email_on_failure': False,
    'email_on_retry': False,
    'retries': 1,
    'retry_delay': timedelta(minutes=5),
}

dag = DAG(
    'dbt_pipeline',
    default_args=default_args,
    description='A DAG to run DBT transformations',
    schedule_interval=timedelta(hours=1),
    catchup=False,
    tags=['dbt', 'data-engineering'],
)

# Task 1: Install DBT dependencies
install_deps = BashOperator(
    task_id='install_dbt_deps',
    bash_command='cd /opt/airflow/dbt && dbt deps',
    dag=dag,
)

# Task 2: Run DBT debug to check connections
debug_connection = BashOperator(
    task_id='debug_connection',
    bash_command='cd /opt/airflow/dbt && dbt debug',
    dag=dag,
)

# Task 3: Run DBT tests
run_tests = BashOperator(
    task_id='run_dbt_tests',
    bash_command='cd /opt/airflow/dbt && dbt test',
    dag=dag,
)

# Task 4: Run DBT models
run_models = BashOperator(
    task_id='run_dbt_models',
    bash_command='cd /opt/airflow/dbt && dbt run',
    dag=dag,
)

# Task 5: Generate DBT documentation
generate_docs = BashOperator(
    task_id='generate_dbt_docs',
    bash_command='cd /opt/airflow/dbt && dbt docs generate',
    dag=dag,
)

# Task 6: Run DBT tests again after models are built
final_tests = BashOperator(
    task_id='final_dbt_tests',
    bash_command='cd /opt/airflow/dbt && dbt test',
    dag=dag,
)

# Define task dependencies
install_deps >> debug_connection >> run_tests >> run_models >> generate_docs >> final_tests
