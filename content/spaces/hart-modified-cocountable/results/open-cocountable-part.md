---
name: The cocountable part is an open subspace
status: lean
lean: TopologyByExample.HartModifiedCocountable.isOpenEmbedding_cocountableInclusion
---
## Statement

The inclusion of $Y$ is an open embedding.

## Proof

The trace on $Y$ of a nonempty open set has countable complement. Conversely,
if $U$ is a nonempty cocountable subset of $Y$, its complement in $X$ is the
union of a countable subset of $Y$ and the countable set $Z$. Its trace on $Z$
is empty, so $U$ is open in $X$. $\blacksquare$
