import boto3
import yaml

with open("aws_credentials.yml", "r", encoding="utf-8") as file:
    aws_credentials = yaml.safe_load(file)

session = boto3.Session(
    aws_access_key_id=aws_credentials["aws_access_key_id"],
    aws_secret_access_key=aws_credentials["aws_secret_access_key"],
    region_name=aws_credentials["aws_region_name"],
)

files = ["fact_1.csv", "stores_1.csv", "department_1.csv"]
bucket_name = "awswalmartprojectdea"
folder_name = "data"

s3_client = session.client("s3")

for filename in files:
    try:
        s3_client.upload_file(
            Filename=filename,
            Bucket=bucket_name,
            Key=f"{folder_name}/{filename}",
        )
        print(f"{filename} uploaded successfully")
    except Exception as error:
        print(f"Upload failed for {filename}: {error}")
