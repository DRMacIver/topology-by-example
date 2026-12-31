---
name: A test for limit point compactness in σ-discrete pseudonormal spaces
kind: general
concerns:
  properties: [sigma-discrete, pseudonormal, core-compact, weakly-locally-compact,
    limit-point-compact, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.PseudonormalSpace.limitPointCompact_of_sigmaDiscrete_finite_range
---
## Statement

Suppose a [σ-discrete](../properties/sigma-discrete.md)
[pseudonormal](../properties/pseudonormal.md) space $X$ is
[weakly locally compact](../properties/weakly-locally-compact.md) or
[core-compact](../properties/core-compact.md). If every locally constant
map $X\to\mathbb N$ has finite image, then $X$ is
[limit point compact](../properties/limit-point-compact.md).

## Proof

Fix a closed point $x$. In the weakly locally compact case let $K$ be
a compact neighbourhood of $x$. Pseudonormality separates $\{x\}$ from
$X\setminus\operatorname{int}K$ by disjoint open sets $U$ and $V$.
Then $\overline U$ misses $V$ and is a closed subset of $K$, hence
compact. In the core-compact case $x$ also has an
[open neighbourhood with compact closure](core-compact-pseudonormal-closed-point-implies-not-nowhere-locally-compact.md).

Thus each closed point has a compact closed neighbourhood. By
σ-discreteness and pseudonormality it has
[arbitrarily small clopen neighbourhoods](compact-clopen-neighbourhoods-sigma-discrete.md).
Now apply the [closed point test](clopen-bases-at-closed-points-limit-point.md).
$\blacksquare$

## Consequence

As in the [closed point test](clopen-bases-at-closed-points-limit-point.md),
$X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
