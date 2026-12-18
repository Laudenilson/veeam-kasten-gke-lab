# Teste de backup e restauração

Registre data, versão do Kasten, versão do cluster, nome da policy e identificador do restore.

1. Crie registros de teste identificáveis no Linkding.
2. Execute a policy e confirme sucesso do snapshot e da exportação para GCS.
3. Registre início e término do backup.
4. Em ambiente controlado, simule perda lógica sem apagar dados importantes.
5. Restaure para namespace alternativo conforme o procedimento da versão Kasten.
6. Confirme pod iniciado, PVC Bound e presença dos registros de teste.
7. Registre início/fim do restore e calcule o RTO observado.
8. Limpe recursos temporários somente após validar as evidências.

Evidências: status da policy/restore, VolumeSnapshot/PV, objetos no bucket, validação funcional e RPO/RTO medidos.

Não declare um backup recuperável apenas porque o job terminou com sucesso: valide um restore real.
