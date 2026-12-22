---
name: A nonempty functionally Hausdorff, pseudocompact, σ-compact space is not nowhere locally compact
kind: implication
hypotheses: [functionally-hausdorff, pseudocompact, sigma-compact]
conclusion: ~nowhere-locally-compact
conditions: [nonempty]
status: lean
lean: TopologyByExample.not_nowhereLocallyCompactSpace_of_pseudocompactSpace
---
## Statement

No nonempty [functionally Hausdorff](../properties/functionally-hausdorff.md), [pseudocompact](../properties/pseudocompact.md) and [σ-compact](../properties/sigma-compact.md) space is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

By the theorem on [pseudocompact σ-compact spaces and the Stone–Čech compactification](pseudocompact-sigma-compact-stone-cech.md) and the remark after it, the canonical map $e\colon X\to\beta X$ is a continuous bijection onto a compact Hausdorff space. Let $X=\bigcup_nK_n$ with $K_n$ compact. The sets $e(K_n)$ are closed and cover $\beta X$, which is not empty. By the Baire category theorem some $e(K_n)$ has nonempty interior $W$. The set $U=e^{-1}(W)$ is open in $X$ and not empty, and $U\subseteq K_n$, because $e$ is injective. So the compact set $K_n$ has nonempty interior. $\blacksquare$
