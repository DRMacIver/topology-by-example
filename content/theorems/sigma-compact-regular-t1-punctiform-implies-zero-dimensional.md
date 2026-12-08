---
name: Sigma-compact regular T1 punctiform spaces are zero-dimensional
kind: implication
hypotheses:
- sigma-compact
- regular
- t1
- punctiform
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md), [regular](../properties/regular.md) [$T_1$](../properties/t1.md), [punctiform](../properties/punctiform.md) space is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Write the space as a countable union of compact subsets $K_n$. Each $K_n$ is compact Hausdorff and punctiform, hence zero-dimensional. A $\sigma$-compact regular $T_1$ space is Lindel\"of and therefore normal; by the countable sum theorem for zero-dimensional closed subsets in normal spaces, the whole space is zero-dimensional. $\blacksquare$
