# Plano de implementação

## Arquitetura
- Terraform provisiona VPC, subnet VPC-native, GKE Standard regional e bucket GCS privado.
- Linkding executa no namespace linkding, com dados persistidos em PVC.
- Veeam Kasten K10 será instalado no namespace kasten-io conforme matriz de compatibilidade e documentação oficial da versão escolhida.
- CSI snapshots protegem o Persistent Disk; um Location Profile do Kasten exporta cópias para GCS.
- Cloud Logging/Monitoring e Managed Service for Prometheus compõem a base de observabilidade.

## Etapas
1. Confirmar projeto GCP e faturamento.
2. Revisar terraform.tfvars, custos e permissões; executar Terraform localmente.
3. Conectar kubectl e validar nós, StorageClass e driver PD CSI.
4. Criar Secret do Linkding fora do Git e aplicar k8s/linkding.yaml.
5. Instalar Kasten K10 conforme documentação oficial e validar licença/limites da edição.
6. Aplicar VolumeSnapshotClass e confirmar que o Kasten a reconhece.
7. Criar Location Profile para GCS com identidade de menor privilégio.
8. Criar policy recorrente para namespace linkding, com snapshots e exportação.
9. Restaurar em namespace separado e registrar evidências.

## Observabilidade
Acompanhar métricas do cluster no Cloud Monitoring, logs de workloads no Cloud Logging, métricas Prometheus suportadas e estado de policies/jobs/snapshots/exports/restores no Kasten. Complementar com dashboards e alertas após a instalação.

ATENÇÃO: manifests são uma base inicial. Confirme versões de Kubernetes, Kasten, CRDs e charts antes de aplicar. A sintaxe de policies e Location Profiles varia por versão; valide os recursos contra a documentação instalada.
