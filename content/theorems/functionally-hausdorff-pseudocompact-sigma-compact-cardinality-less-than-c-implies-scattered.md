---
name: A functionally Hausdorff, pseudocompact, σ-compact space with fewer than continuum many points is scattered
kind: implication
hypotheses: [functionally-hausdorff, pseudocompact, sigma-compact, cardinality-less-than-c]
conclusion: scattered
status: lean
lean: TopologyByExample.scatteredSpace_of_pseudocompactSpace
---
## Statement

Every [functionally Hausdorff](../properties/functionally-hausdorff.md), [pseudocompact](../properties/pseudocompact.md) and [σ-compact](../properties/sigma-compact.md) space with [fewer than $\mathfrak c$ points](../properties/cardinality-less-than-c.md) is [scattered](../properties/scattered.md).

## Proof

By the theorem on [pseudocompact σ-compact spaces and the Stone–Čech compactification](pseudocompact-sigma-compact-stone-cech.md) and the remark after it, the canonical map $e\colon X\to\beta X$ is a continuous bijection onto a compact Hausdorff space. So $\beta X$ has fewer than $\mathfrak c$ points. [Countably compact Urysohn spaces with fewer than $\mathfrak c$ points are scattered](countably-compact-urysohn-cardinality-less-than-c-implies-scattered.md), so $\beta X$ is scattered.

Let $A\subseteq X$ be nonempty. The set $e(A)$ has an isolated point $e(a)$, so there is an open set $W\subseteq\beta X$ with $W\cap e(A)=\{e(a)\}$. Then $e^{-1}(W)\cap A=\{a\}$, because $e$ is injective. So $a$ is an isolated point of $A$. $\blacksquare$
