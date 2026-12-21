---
value: true
status: lean
lean: TopologyByExample.WindowCone.Concrete.weaklyLindelof
---
## Proof

Write $Y=\{z\in X:h(z)<1\}$. Every neighbourhood of $(x,1)$ in $X$
contains a point $(x,t)$ with $t<1$, so $Y$ is dense. It is also
σ-compact. Indeed, the sets $\{z:h(z)\le r\}$ for rational $0<r<1$
are closed in the [compact full cone](../../theorems/uniform-cone-compact.md)
and their union is $Y$. Thus $Y$ is
[Lindelöf](../../theorems/sigma-compact-implies-lindelof.md).
A [dense Lindelöf subspace suffices](../../theorems/dense-lindelof-subspace-implies-weakly-lindelof.md)
for weak Lindelöfness. $\blacksquare$
