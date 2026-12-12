---
name: Weak local compactness and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: weakly-locally-compact
status: lean
lean: TopologyByExample.CofiniteRefinement.weaklyLocallyCompactSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [weakly
locally compact](../properties/weakly-locally-compact.md) if and only if $X$ is weakly
locally compact.

## Proof

A compact neighbourhood in $X$ is still a neighbourhood in $R(X)$ and remains
[compact](cofinite-refinement-compact.md). Conversely, a compact neighbourhood $K$ of
$x$ in $R(X)$ contains a basic neighbourhood $U\setminus F$. The set $K\cup F$ is
compact in $X$ and contains the open neighbourhood $U$ of $x$. $\blacksquare$
