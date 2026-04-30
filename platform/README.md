# Platform layer

Esta capa NO crea EC2 Auto Scaling Groups ni Classic ELB.

En una arquitectura EKS:

- El escalado de nodos va en `infrastructure/eks.tf` mediante EKS managed node groups.
- El escalado de pods va en Kubernetes con HPA.
- El balanceador para aplicaciones se crea con Kubernetes Service/Ingress, no con `aws_elb` clásico.
- SNS, alarmas, add-ons, observabilidad e integraciones sí pueden vivir aquí.
