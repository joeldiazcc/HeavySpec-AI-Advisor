provider "aws" {
  region = "us-west-2"  
}

module "bedrock_kb" {
  source = "../modules/bedrock_kb" 

  knowledge_base_name        = "my-bedrock-kb"
  knowledge_base_description = "Knowledge base connected to Aurora Serverless database"

  aurora_arn        = "arn:aws:rds:us-west-2:7857323843293:cluster:bedrock-aurora-serverless"
  aurora_db_name    = "mybedrock"
  aurora_endpoint   = "bedrock-aurora-serverless.cluster-hfksuenvjsfh.us-west-2.rds.amazonaws.com"
  aurora_table_name = "bedrock_integration.bedrock_kb"
  aurora_primary_key_field = "id"
  aurora_metadata_field = "metadata"
  aurora_text_field = "chunks"
  aurora_verctor_field = "embedding"
  aurora_username   = "dbadmin"
  aurora_secret_arn = "arn:aws:secretsmanager:us-west-2:7857323843293:secret:bedrock-aurora-serverless-Op9ZlB"
  s3_bucket_arn = "arn:aws:s3:::bedrock-kb-7857323843293"
}