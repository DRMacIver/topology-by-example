---
name: The space contains a copy of the positive countable ordinals
status: lean
lean: TopologyByExample.OpenLongRay.isInducing_ofIoi
order: 3
---
## Statement

Let $P = \{\alpha \in \omega_1 : \alpha > 0\}$, with the subspace topology of $\omega_1$, and let
$g : P \to M$ be $g(\alpha) = (\alpha, 0)$. Then the open sets of $P$ are exactly the preimages
$g^{-1}(U)$ of the open sets $U$ of $M$.

## Proof

The map $\alpha \mapsto (\alpha, 0)$ from $\omega_1$ to the long ray is continuous, as shown in
[the result on the copy of $\omega_1$ in the long ray](../../long-ray/results/omega-one-embeds.md), so
its restriction $g$, with values in $M$, is continuous. It is strictly increasing. Both $P$ and $M$
carry the order topologies of their orders, being rays of $\omega_1$ and of the long ray. So the
statement follows from the theorem that
[a continuous strictly increasing map between linearly ordered spaces is an embedding](../../../theorems/strictly-increasing-continuous-embedding.md).
$\blacksquare$
