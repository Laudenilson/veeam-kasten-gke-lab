# Terraform

Provisiona VPC, subnet VPC-native, GKE Standard regional, service account dos nós e bucket GCS privado.

Pré-requisitos: Terraform >= 1.6, Google Cloud SDK, projeto GCP com faturamento e permissões para criar rede, GKE, IAM e Cloud Storage.

1. Execute gcloud auth application-default login.
2. Selecione o projeto com gcloud config set project SEU_PROJECT_ID.
3. Copie terraform.tfvars.example para terraform.tfvars e informe project_id e bucket_name.
4. Execute terraform init, terraform fmt -recursive, terraform validate, terraform plan e revise o plano antes de terraform apply.
5. Conecte o kubectl usando o output get_credentials_command.

O control plane é regional, mas o node pool fica restrito às zonas definidas em node_locations. O padrão do laboratório é uma única zona (southamerica-east1-a) com node_count_per_zone=1, reduzindo o custo de compute em comparação com nós distribuídos por todas as zonas. Isso reduz a disponibilidade da camada de nós e não equivale a um cluster de produção altamente disponível.

Atenção: GKE, discos, IPs, tráfego e armazenamento geram custos. A configuração inicial usa nós com IP externo para simplificar o laboratório; não é produção. Revise o plano antes de aplicar. Nunca versione tfvars, state, credenciais ou secrets.
