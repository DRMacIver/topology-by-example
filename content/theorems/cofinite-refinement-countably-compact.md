---
name: Countable compactness and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: countably-compact
status: lean
lean: TopologyByExample.CofiniteRefinement.countablyCompactSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [countably
compact](../properties/countably-compact.md) if and only if $X$ is countably compact.

## Proof

The identity $R(X)\to X$ is continuous. Conversely suppose $X$ is countably compact
and let $(x_n)$ be a sequence. If a point occurs infinitely often, it is a cluster
point in the refinement. Otherwise the sequence eventually avoids each finite set, so
every cluster point of the sequence in $X$ remains a cluster point in $R(X)$.
$\blacksquare$
