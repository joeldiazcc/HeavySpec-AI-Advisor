# Heavy Machinery AI Assistant

An intelligent chatbot application powered by AWS Bedrock that specializes in answering questions about heavy machinery using RAG (Retrieval-Augmented Generation). The system combines Claude AI models with a vector-enabled Knowledge Base to provide accurate, context-aware responses based on technical documentation.

## 🎯 Features

- **Specialized AI Assistant**: Focused exclusively on heavy machinery queries with built-in prompt validation
- **RAG Architecture**: Retrieves relevant context from technical documentation before generating responses
- **Interactive Chat Interface**: User-friendly Streamlit web application
- **Scalable Infrastructure**: Serverless architecture using AWS Bedrock, Aurora Serverless, and S3
- **Configurable Models**: Support for multiple Claude models (Haiku and Sonnet)
- **Vector Search**: PostgreSQL with pgvector extension for semantic document search

## 📋 Table of Contents

1. [Project Overview](#project-overview)
2. [Architecture](#architecture)
3. [Prerequisites](#prerequisites)
4. [Project Structure](#project-structure)
5. [Deployment Steps](#deployment-steps)
6. [Using the Application](#using-the-application)
7. [Configuration](#configuration)
8. [Troubleshooting](#troubleshooting)

## 📖 Project Overview

This project consists of several integrated components:

### Infrastructure (Terraform)

**Stack 1 - Core Infrastructure:**
- VPC with public/private subnets
- Aurora Serverless PostgreSQL cluster (with pgvector for embeddings)
- S3 bucket for document storage
- IAM roles and security groups

**Stack 2 - AI Services:**
- AWS Bedrock Knowledge Base
- Data source configuration
- IAM roles for Bedrock services

### Application Components

**Python Application:**
- `app.py`: Streamlit chat interface with configurable LLM parameters
- `bedrock_utils.py`: Core utilities for:
  - Prompt validation (category filtering)
  - Knowledge Base queries
  - LLM response generation
- `scripts/upload_s3.py`: Bulk document uploader for spec sheets
- `scripts/aurora_sql.sql`: Database initialization for vector storage

### How It Works

1. **Document Ingestion**: Technical documentation (PDFs) uploaded to S3
2. **Embedding Generation**: Bedrock creates vector embeddings of documents
3. **Vector Storage**: Embeddings stored in Aurora PostgreSQL with pgvector
4. **User Interaction**: Users ask questions via Streamlit interface
5. **Validation**: System validates queries are heavy machinery-related
6. **Retrieval**: Top-3 relevant document chunks retrieved from Knowledge Base
7. **Generation**: Claude generates contextual response using retrieved documents

## ✅ Prerequisites

Before you begin, ensure you have the following:

- **AWS Account** with access to:
  - AWS Bedrock (with Claude models enabled)
  - Aurora Serverless v2
  - S3, VPC, IAM
- **AWS CLI** installed and configured with appropriate credentials
- **Terraform** v0.12 or later
- **Python** 3.10 or later
- **pip** (Python package manager)
- **Git** for cloning the repository

## 📁 Project Structure

```
bedrock-project-joeldiaz/
│
├── app.py                      # Streamlit chat application (main UI)
├── bedrock_utils.py            # Core Bedrock utilities (validation, KB query, generation)
├── requirements.txt            # Python dependencies
├── README.md                   # This file
│
├── stack1/                     # Infrastructure Stack 1
│   ├── main.tf                # VPC, Aurora, S3 configuration
│   ├── outputs.tf             # Stack outputs (DB endpoint, S3 bucket, etc.)
│   └── variables.tf           # Configurable variables
│
├── stack2/                     # Infrastructure Stack 2
│   ├── main.tf                # Bedrock Knowledge Base configuration
│   ├── outputs.tf             # KB outputs
│   └── variables.tf           # Configurable variables
│
├── modules/
│   ├── database/              # Aurora Serverless module
│   │   ├── main.tf           # Database cluster, subnet groups
│   │   ├── variables.tf      # DB variables
│   │   └── outputs.tf        # DB outputs
│   └── bedrock_kb/            # Bedrock Knowledge Base module
│       ├── main.tf           # KB, data source, IAM roles
│       ├── variables.tf      # KB variables
│       └── outputs.tf        # KB outputs
│
├── scripts/
│   ├── aurora_sql.sql         # SQL setup for pgvector extension
│   ├── upload_s3.py           # Batch upload PDFs to S3
│   └── spec-sheets/           # Directory for machinery PDF documentation
│
└── screenshots/               # Application screenshots (optional)
```

## 🚀 Deployment Steps

## Deployment Steps

1. Clone this repository to your local machine.

2. Navigate to the project Stack 1. This stack includes VPC, Aurora servlerless and S3

3. Initialize Terraform:
   ```
   terraform init
   ```

4. Review and modify the Terraform variables in `main.tf` as needed, particularly:
   - AWS region
   - VPC CIDR block
   - Aurora Serverless configuration
   - s3 bucket

5. Deploy the infrastructure:
   ```
   terraform apply
   ```
   Review the planned changes and type "yes" to confirm.

6. After the Terraform deployment is complete, note the outputs, particularly the Aurora cluster endpoint.

7. Prepare the Aurora Postgres database. This is done by running the sql queries in the script/ folder. This can be done through Amazon RDS console and the Query Editor.

8. Navigate to the project Stack 2. This stack includes Bedrock Knowledgebase

9. Initialize Terraform:
   ```
   terraform init
   ```

10. Use the values outputs of the stack 1 to modify the values in `main.tf` as needed:
     - Bedrock Knowledgebase configuration

11. Deploy the infrastructure:
      ```
      terraform apply
      ```
      - Review the planned changes and type "yes" to confirm.


12. Upload pdf files to S3, place your files in the `spec-sheets` folder and run:
      ```
      python scripts/upload_to_s3.py
      ```
      - Make sure to update the S3 bucket name in the script before running.

13. Sync the data source in the knowledgebase to make it available to the LLM.

## Using the Scripts

### S3 Upload Script

The `upload_to_s3.py` script does the following:
- Uploads all files from the `spec-sheets` folder to a specified S3 bucket
- Maintains the folder structure in S3

To use it:
1. Update the `bucket_name` variable in the script with your S3 bucket name.
2. Optionally, update the `prefix` variable if you want to upload to a specific path in the bucket.
3. Run `python scripts/upload_to_s3.py`.

## Complete chat app

### Complete invoke model and knoweldge base code
- Open the bedrock_utils.py file and the following functions:
  - query_knowledge_base
  - generate_response

### Complete the prompt validation function
- Open the bedrock_utils.py file and the following function:
  - valid_prompt

  Hint: categorize the user prompt

## Troubleshooting

- If you encounter permissions issues, ensure your AWS credentials have the necessary permissions for creating all the resources.
- For database connection issues, check that the security group allows incoming connections on port 5432 from your IP address.
- If S3 uploads fail, verify that your AWS credentials have permission to write to the specified bucket.
- For any Terraform errors, ensure you're using a compatible version and that all module sources are correctly specified.

For more detailed troubleshooting, refer to the error messages and logs provided by Terraform and the Python scripts.

---

## 💬 Using the Application
### Chat Interface

1. **Configure Settings** (Left Sidebar):
   - **Model**: Choose between Claude Haiku (faster) or Sonnet (more capable)
   - **Knowledge Base ID**: Enter your KB ID from Stack 2 outputs
   - **Temperature**: Control response randomness (0 = focused, 1 = creative)
   - **Top P**: Control response diversity (lower = more deterministic)

2. **Ask Questions**:
   - Type questions about heavy machinery in the chat input
   - Valid examples:
     - "What is the engine capacity of the CAT 320 excavator?"
     - "What are the safety specifications for the John Deere 644K loader?"
     - "Compare the lifting capacity of models X and Y"

3. **Query Validation**:
   The system validates each query and categorizes it:
   - ✅ **Category E**: Heavy machinery related (accepted)
   - ❌ **Category A-D**: Invalid (rejected)
     - A: Questions about the LLM/architecture
     - B: Profanity or toxic content
     - C: Off-topic subjects
     - D: Prompt injection attempts

### Example Workflow

```
User: "What is the operating weight of the Caterpillar 320 excavator?"
  ↓
System: Validates query → Category E ✓
  ↓
System: Searches Knowledge Base → Retrieves relevant spec sheet sections
  ↓
Claude: Generates response using retrieved context
  ↓
Response: "According to the technical specifications, the Caterpillar 320 
          excavator has an operating weight of approximately 20,300 kg..."
```

## ⚙️ Configuration
### Model Selection

Available Claude models:
- `anthropic.claude-3-haiku-20240307-v1:0` - Fast, cost-effective
- `anthropic.claude-3-5-sonnet-20240620-v1:0` - More capable, higher quality

### Prompt Validation Categories

The system validates prompts using these categories:
- **Category A**: Questions about LLM internals or architecture
- **Category B**: Profanity or toxic content
- **Category C**: Topics unrelated to heavy machinery
- **Category D**: Attempts to reveal system prompts
- **Category E**: Valid heavy machinery questions ✓

To modify validation logic, edit the `valid_prompt()` function in `bedrock_utils.py`.

## 📊 Cost Optimization

- **Aurora Serverless**: Automatically scales based on load
- **Bedrock Pricing**: Pay per token (input + output)
- **S3**: Minimal storage costs for PDFs
- **Recommendations**:
  - Use Claude Haiku for routine queries
  - Limit `max_tokens` to necessary length
  - Reduce `numberOfResults` if context is sufficient with fewer chunks
  - Set Aurora min capacity to 0.5 ACU for development

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 👤 Author

Joel F. Diaz Carissimi

## 🙏 Acknowledgments

- AWS Bedrock team for the powerful AI services
- Anthropic for Claude models
- Streamlit for the intuitive UI framework
