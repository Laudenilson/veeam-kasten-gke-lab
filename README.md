# Veeam Kasten + GKE Lab

Laboratório de portfólio para executar Linkding no Google Kubernetes Engine (GKE), proteger dados com Veeam Kasten e validar backup e restauração.

## Componentes

- Google Cloud: VPC, GKE Standard regional e bucket GCS privado.
- Kubernetes: Linkding, PersistentVolumeClaim e CSI VolumeSnapshotClass.
- Proteção de dados: Veeam Kasten K10 (instalação e policy a concluir após provisionamento).
- Observabilidade: Cloud Logging, Cloud Monitoring e Managed Service for Prometheus.
- Automação: Terraform e GitHub Actions.

## Estrutura

- terraform/: infraestrutura como código.
- k8s/: manifests da aplicação e storage.
- docs/: plano, segurança e roteiro de restore.
- .github/workflows/: validações de CI.

## Próximos passos

1. Confirmar o projeto GCP e o faturamento.
2. Preencher terraform/terraform.tfvars localmente.
3. Revisar custos e executar Terraform conforme terraform/README.md.
4. Implantar Linkding e instalar Kasten conforme documentação oficial compatível com o cluster.
5. Configurar Location Profile para GCS, policy de backup e executar restore de teste.

## Estado atual

A estrutura inicial está versionada. Nenhum recurso GCP foi provisionado e nenhum backup/restore foi executado ainda. O manifesto do Linkding usa a tag latest provisoriamente; fixe uma versão antes de uma execução reproduzível.

## Aviso de custos

GKE regional, nós, discos persistentes, IPs, tráfego e armazenamento GCS podem gerar cobranças. Leia terraform/README.md antes de aplicar.
