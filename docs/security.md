# Segurança

- Use projeto GCP dedicado e revise custos antes de provisionar.
- Não versione terraform.tfvars, state, credenciais, kubeconfig ou Secrets.
- Mantenha o bucket privado, com Uniform Bucket-Level Access e Public Access Prevention.
- Use IAM de menor privilégio para a identidade Kasten; evite chaves JSON de service account.
- Prefira Workload Identity quando suportado pelo fluxo Kasten/GCS da versão escolhida.
- Restrinja acesso ao dashboard Kasten; não exponha serviços administrativos publicamente.
- Use TLS e autenticação antes de publicar o Linkding externamente.
- Fixe versões de imagens e charts antes de uma demonstração reproduzível; a tag latest no manifesto é provisória.
- Faça restore real e valide a integridade dos dados.
- A configuração inicial não habilita nós privados nem Cloud NAT; não é arquitetura de produção.
