---
name: An open extension is Alexandrov iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: alexandrov
status: lean
lean: TopologyByExample.OpenExtension.alexandrovDiscrete_iff
---
## Statement

$X^{\triangledown}$ is [Alexandrov](../properties/alexandrov.md) if and only if $X$ is Alexandrov.

## Proof

*If $X$ is Alexandrov.* Let $\mathcal{U}$ be a family of open sets of $X^{\triangledown}$. If every member contains $p$, every member is $X^{\triangledown}$, and so is the intersection. Otherwise the intersection misses $p$, and it is the intersection of the open sets $U \cap X$ of $X$, which is open in $X$ and hence in $X^{\triangledown}$.

*If $X^{\triangledown}$ is Alexandrov.* By the theorem that [$X$ is an open subspace of $X^{\triangledown}$](open-extension-open-subspace.md), $X$ is a subspace of $X^{\triangledown}$, and an intersection of open sets of $X$ is the trace on $X$ of the intersection of open sets of $X^{\triangledown}$, which is open. $\blacksquare$
