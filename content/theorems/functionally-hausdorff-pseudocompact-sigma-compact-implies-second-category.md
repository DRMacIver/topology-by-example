---
name: A nonempty functionally Hausdorff, pseudocompact, σ-compact space is of second category
kind: implication
hypotheses: [functionally-hausdorff, pseudocompact, sigma-compact]
conclusion: second-category
conditions: [nonempty]
status: lean
lean: TopologyByExample.not_isMeagre_univ_of_pseudocompactSpace
---
## Statement

Every nonempty [functionally Hausdorff](../properties/functionally-hausdorff.md), [pseudocompact](../properties/pseudocompact.md) and [σ-compact](../properties/sigma-compact.md) space is [of second category](../properties/second-category.md).

## Proof

By the theorem on [pseudocompact σ-compact spaces and the Stone–Čech compactification](pseudocompact-sigma-compact-stone-cech.md) and the remark after it, the canonical map $e\colon X\to\beta X$ is a continuous bijection onto a compact Hausdorff space. Let $X=\bigcup_nK_n$ with $K_n$ compact. The sets $e(K_n)$ are closed and cover $\beta X$, which is not empty. By the Baire category theorem some $e(K_n)$ has nonempty interior $W$. The set $U=e^{-1}(W)$ is open in $X$ and not empty, and $U\subseteq K_n$, because $e$ is injective.

The space $X$ is Hausdorff, so $K_n$ is a compact Hausdorff space. Its open subset $U$ is locally compact and Hausdorff, and hence a [Baire space](../properties/baire.md), since [weakly locally compact regular spaces are Baire spaces](regular-weakly-locally-compact-implies-baire.md). Since $U$ is not empty, it is not a countable union of nowhere dense subsets of $U$. The intersection of a nowhere dense subset of $X$ with the open set $U$ is nowhere dense in $U$. So $X$ is not a countable union of nowhere dense sets. $\blacksquare$
