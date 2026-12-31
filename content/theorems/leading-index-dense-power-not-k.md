---
name: 'Powers of leading-index groups over incompatible diagonals have no dense $k_1$-subspace'
kind: general
concerns:
  properties: [countable, t1, k1-space, k2-space, sequential]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Crossed.dense_power_not_k
---
## Statement

Take a [leading-index group](../families/leading-index-groups/index.md)
$G$ labelled by a [matrix space with incompatible diagonals](../families/paired-alpha-matrices/index.md),
with its corner as root. If $I$ is countable and has at least two
elements, no dense subspace of $G^I$ is a
[$k_1$-space](../properties/k1-space.md).

## Proof

Every dense subspace $D$ of $G^I$ has the
[paired cells as a retract](leading-index-paired-cell-retraction.md).
Since $G$ is Hausdorff, so is $D$, and this copy of the paired
cells is closed in $D$. Indeed it is the equalizer of the retraction
viewed as a self-map of $D$ and the identity.

The $k_1$ property passes to closed subspaces. If $C$ is closed
in a $k_1$-space and $A\subseteq C$ is closed on compact subspaces
of $C$, then for each compact $K$ of the ambient space, $K\cap C$
is compact. Thus $A\cap K$ is closed in $K\cap C$ and hence in $K$.
It follows that $A$ is closed.

If $D$ were a $k_1$-space, the paired cells would therefore form
a countable Hausdorff $k_1$-space, which is
[sequential](k1-kc-countable-compacta-sequential.md).
This contradicts the [failure of sequentiality on the paired cells](paired-matrix-diagonal-nonsequential.md).
The [stronger $k_2$ property](k2-space-implies-k1-space.md) is
also ruled out.
$\blacksquare$
