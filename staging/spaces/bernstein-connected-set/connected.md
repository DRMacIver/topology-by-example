---
value: true
status: lean
lean: instance
---
## Proof

Suppose two open sets $U,V$ in the plane separate $A$. Since $A$ is
[dense](results/density.md), the open set $U\cap V$ must be empty. Both $U$
and $V$ are nonempty. There is then a
[nondegenerate compact connected subset outside their union](../../theorems/plane-open-separation-continuum.md).
It is closed in the plane, so it [meets $A$](results/meets-continua.md).
This contradicts $A\subseteq U\cup V$. $\blacksquare$
