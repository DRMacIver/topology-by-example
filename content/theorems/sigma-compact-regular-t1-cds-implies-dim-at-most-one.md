---
name: Sigma-compact regular T1 spaces with a countable dispersion set have dimension at most one
kind: implication
hypotheses:
- sigma-compact
- regular
- t1
- has-countable-dispersion-set
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md), [regular](../properties/regular.md) [$T_1$](../properties/t1.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) has [dimension at most one](../properties/dim-at-most-one.md).

## Proof

Let $D$ be a countable dispersion set. Its complement $X \setminus D$ is totally disconnected and hence punctiform; writing $X = \bigcup_n K_n$ as a countable union of compact sets and using normality of the Lindel\"of regular space $X$, each finite open cover can be shrunk around the countably many points of $D$ and refined with zero-dimensional covers on the closed pieces disjoint from $D$ so that every point lies in at most two members. $\blacksquare$
