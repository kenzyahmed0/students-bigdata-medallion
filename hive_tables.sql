CREATE DATABASE IF NOT EXISTS bronze;
CREATE DATABASE IF NOT EXISTS silver;
CREATE DATABASE IF NOT EXISTS gold;

CREATE EXTERNAL TABLE IF NOT EXISTS bronze.students (
  student_id STRING,
  name STRING,
  age STRING,
  department STRING
)
STORED AS PARQUET
LOCATION 'hdfs://namenode:9000/lakehouse/bronze/students';

CREATE EXTERNAL TABLE IF NOT EXISTS bronze.attendances (
  student_id STRING,
  `date` STRING,
  status STRING
)
STORED AS PARQUET
LOCATION 'hdfs://namenode:9000/lakehouse/bronze/attendances';

CREATE EXTERNAL TABLE IF NOT EXISTS bronze.grades (
  student_id STRING,
  course STRING,
  grade STRING
)
STORED AS PARQUET
LOCATION 'hdfs://namenode:9000/lakehouse/bronze/grades';

CREATE EXTERNAL TABLE IF NOT EXISTS silver.students (
  student_id STRING,
  name STRING,
  age INT,
  department STRING
)
STORED AS PARQUET
LOCATION 'hdfs://namenode:9000/lakehouse/silver/students';

CREATE EXTERNAL TABLE IF NOT EXISTS silver.attendances (
  student_id STRING,
  `date` DATE,
  status STRING,
  is_present INT
)
STORED AS PARQUET
LOCATION 'hdfs://namenode:9000/lakehouse/silver/attendances';

CREATE EXTERNAL TABLE IF NOT EXISTS silver.grades (
  student_id STRING,
  course STRING,
  grade INT
)
STORED AS PARQUET
LOCATION 'hdfs://namenode:9000/lakehouse/silver/grades';

CREATE EXTERNAL TABLE IF NOT EXISTS gold.student_summary (
  student_id STRING,
  name STRING,
  department STRING,
  avg_grade DOUBLE,
  attendance_pct DOUBLE
)
STORED AS PARQUET
LOCATION 'hdfs://namenode:9000/lakehouse/gold/student_summary';

CREATE EXTERNAL TABLE IF NOT EXISTS gold.department_summary (
  department STRING,
  avg_grade DOUBLE,
  avg_attendance_pct DOUBLE,
  students_count BIGINT
)
STORED AS PARQUET
LOCATION 'hdfs://namenode:9000/lakehouse/gold/department_summary';
