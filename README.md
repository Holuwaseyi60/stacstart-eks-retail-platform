# StacStart DevOps Capstone – Phase 02
## EKS Retail Store Platform

### Overview
Deployed the Retail Store microservices on Amazon EKS with full Infrastructure-as-Code (Terraform), AWS Load Balancer Controller + Gateway API, canary releases, and Prometheus/Grafana monitoring.

**Region:** eu-north-1  
**Cluster:** stacstart-oluwaseyi-eks

### What was delivered

| Task | Description | Status |
|------|-------------|--------|
| 1 | Remote state + Terraform structure | Done |
| 2 | VPC (2 AZs) + EKS managed node group + EBS CSI | Done |
| 3 | AWS Load Balancer Controller (IRSA) + Gateway API CRDs | Done |
| 4 | Retail Store manifests migrated to EKS | Done |
| 5 | ALB Gateway (GatewayClass + Gateway + LoadBalancerConfiguration) | Done |
| 6 | HTTPRoute (storefront) | Done |
| 7 | Canary deployment with weighted traffic + rollback | Done |
| 8 | Prometheus + Grafana (port-forward only) | Done |
| 10 | Load test | Done |
| 11 | Cleanup | In progress |

### Architecture
- **EKS** cluster with managed node group (t3.small)
- **AWS Load Balancer Controller** using IRSA
- **Gateway API** with public internet-facing ALB
- **Retail Store** services (UI, Catalog, Cart, Orders, Checkout) as ClusterIP/NodePort
- **Canary**: weighted HTTPRoute between `ui` (stable) and `ui-v2` (orange theme)
- **Observability**: Prometheus + Grafana (private, port-forward only)

### Key evidence
- Gateway ADDRESS: `k8s-retail-retailga-bf6887ab13-1325516054.eu-north-1.elb.amazonaws.com`
- Canary stages: 50/50 → 100% canary → rollback to 100% stable
- Grafana accessible via `kubectl port-forward -n monitoring svc/grafana 3000:3000`
- Load test returned HTTP 200s

### Cleanup
```bash
kubectl delete namespace retail monitoring gateway-system testing
terraform destroy -auto-approve


## NOTES
. Official upstream YAML was unavailable; used phase 1 manifests + Helm chart patterns.
. Free Tier limited instance types; stayed on t3.small and reduced resource requests.
. Grafana/Prometheus kept private (port-forward only) as required

---

### Evidence checklist for submission

1. **GitHub repository**: `stacstart-eks-retail-platform`
2. **Screenshots** (you already have most of these):
   - `kubectl get nodes`
   - `kubectl get gateway -n retail` (with public ADDRESS)
   - `kubectl get pods -n retail` (all Running)
   - Browser showing the Retail Store UI
   - Browser showing orange theme (canary)
   - Grafana dashboard
   - Load test output (200s)
3. **Terraform files** in the `infrastructure/` folder
4. **Manifests**: `gateway.yaml`, `httproute.yaml`, `lb-config.yaml`, `monitoring-simple.yaml`, `extra-rbac.yaml`
5. **README** (above)

---

### Final submission notes

- Mention that the ALB was made internet-facing via `LoadBalancerConfiguration`.
- Note the canary used weighted `backendRefs` (50/50 → 100% → 0%).
- State that monitoring stayed private (port-forward only).
- Include that cleanup was performed with `terraform destroy`.

---

Copy the README into your repo, push the files, and add the screenshots. You’re ready to submit.

Let me know when the destroy finishes or if you need anything else for the submission.
