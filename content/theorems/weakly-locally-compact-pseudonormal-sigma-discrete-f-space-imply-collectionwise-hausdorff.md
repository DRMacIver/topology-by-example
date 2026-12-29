---
name: Separating closed discrete sets in weakly locally compact σ-discrete F-spaces
kind: implication
hypotheses: [weakly-locally-compact, pseudonormal, sigma-discrete, f-space]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_weaklyLocallyCompact_sigmaDiscrete
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md),
[pseudonormal](../properties/pseudonormal.md),
[σ-discrete](../properties/sigma-discrete.md)
[$F$-space](../properties/f-space.md)
is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $x$ be a closed point and $K$ a compact neighbourhood of $x$.
By pseudonormality, $\{x\}$ and $X\setminus\operatorname{int}K$ have
disjoint open neighbourhoods $U$ and $V$. Thus $\overline U$ misses
$V$ and lies in $K$. This makes $\overline U$ a compact closed
neighbourhood of $x$. Now apply
[separation by smallest clopen neighbourhoods](closed-points-and-least-clopen-neighbourhoods.md).
$\blacksquare$
