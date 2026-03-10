# Disaster Recovery Plan

## Backup Policy (Velero)
- **Tool**: Velero
- **Storage**: Amazon S3 (encrypted)
- **Frequency**: Automated daily backups of all namespaces and Persistent Volumes.
- **Retention**: 30 days.

## Restore Procedure
1. Install Velero CLI: `brew install velero`
2. Connect to the cluster.
3. View backups: `velero backup get`
4. Restore from latest: `velero restore create --from-backup <BACKUP_NAME>`

## RPO & RTO
- **RPO (Recovery Point Objective)**: 24 hours (daily backup).
- **RTO (Recovery Time Objective)**: < 1 hour for platform restoration.

## Cross-Region DR
To enable cross-region recovery, replicate the S3 backup bucket to another region using S3 Cross-Region Replication (CRR).
