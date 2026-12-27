---
name: Contractibility of punctures mapping properly to weakly infinite-dimensional spaces
kind: general
concerns:
  properties: [contractible, metrizable, weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.contractible_of_proper_weaklyInfiniteDimensional_compl
---
## Statement

Let $X$ be a [contractible](../properties/contractible.md) metric space
and $a$ a [homotopically unstable point](unstable-point-localization.md).
If $P=X\setminus\{a\}$ is nonempty and admits a continuous closed map
with compact fibres to a [weakly infinite-dimensional space](../properties/weakly-infinite-dimensional.md),
then $P$ is contractible.

## Proof

As a metric space $P$ is normal and paracompact. The given proper
map therefore [supplies compatible indices](weak-dimension-proper-indices.md).
Consequently inclusion induces a [bijection](compatible-cylinder-avoidance.md)
$[P,P]\to[P,X]$ of free homotopy classes. Since $X$ is contractible,
the identity of $P$ and a constant map have the same image. They are
therefore homotopic in $P$. $\blacksquare$
