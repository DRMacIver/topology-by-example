---
name: Sigma-compact second-countable Hausdorff Baire CDH spaces are locally compact
kind: implication
hypotheses:
- sigma-compact
- second-countable
- t2
- baire
- countable-dense-homogeneous
conclusion: locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.sigmaCompact_secondCountable_t2_baire_cdh_locallyCompact
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md), [second-countable](../properties/second-countable.md), [Hausdorff](../properties/t2.md), [Baire](../properties/baire.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space is [locally compact](../properties/locally-compact.md).

## Proof

Let $L$ be the open set of points admitting a compact neighbourhood. Writing $X = \bigcup_n K_n$ with each $K_n$ compact (hence closed), Baire category implies that some $K_n$ has nonempty interior, so $L$ is nonempty whenever $X$ is nonempty. Because $L$ is invariant under every autohomeomorphism, countable dense homogeneity forces $X \setminus L$ to be empty: otherwise, adjoining a point of $X \setminus L$ to a countable dense subset of $L$ would produce two countable dense sets with different numbers of points outside $L$, which no autohomeomorphism can match. $\blacksquare$
