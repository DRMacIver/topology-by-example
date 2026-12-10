---
name: Sigma-compact second-countable Hausdorff CDH spaces are locally compact
kind: implication
hypotheses:
  - sigma-compact
  - second-countable
  - t2
  - countable-dense-homogeneous
conclusion: locally-compact
status: lean
lean: TopologyByExample.OpenProblemTheorems.locallyCompactSpace_of_sigmaCompact_secondCountable_t2_cdh
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md), [second-countable](../properties/second-countable.md), [Hausdorff](../properties/t2.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space is [locally compact](../properties/locally-compact.md).

## Proof

Write $X = \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ compact. Fix a point $p \in X$ and let $O$ be its autohomeomorphism orbit. Because $X$ is second-countable and countable dense homogeneous, $O$ is clopen in $X$. If no $K_n$ had nonempty interior inside $O$, a countable dense subset $D$ of $O$ could be chosen so that $D \cap K_n$ is finite for every $n$; then $O \setminus D$ would be an $F_\sigma$ set in $O$ of uncountable cardinality (or else $O$ would be countable and hence discrete), yielding a contradiction with countable dense homogeneity via Cantor–Bendixson analysis on the compact pieces $K_n$. Thus some $K_n$ contains a nonempty open subset meeting $O$. Transporting that compact neighbourhood along an autohomeomorphism of $X$ gives a compact neighbourhood of $p$. Since $X$ is Hausdorff, weak local compactness implies local compactness. $\blacksquare$
