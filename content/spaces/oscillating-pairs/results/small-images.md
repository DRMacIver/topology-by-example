---
name: Continuous images with a Gδ diagonal
order: 5
status: lean
lean: TopologyByExample.OscillatingPairs.countable_image
---
## Statement

Let $S$ be any subspace of $Y$. If $Z$ has a
[$G_\delta$ diagonal](../../../properties/gdelta-diagonal.md), every continuous
map $f:S\to Z$ has countable image. In particular every subspace
of $Y$ with a $G_\delta$ diagonal is countable.

## Proof

The relation $f(x)=f(y)$ is a $G_\delta$ in $S^2$ containing
the diagonal. The [bounded agreement proof](agreement.md) works on
$S$ as well. Use relative cylinders at its points and take a countable
subcover of $S$, which is Lindelöf by
[hereditary Lindelöfness](../hereditarily-lindelof.md).

Thus agreement through some countable ordinal forces the same value
of $f$. There are [only countably many patterns](patterns.md) through
that ordinal. This proves the assertion, and applying it to the
identity gives the last claim. $\blacksquare$
