---
name: Indiscrete T₀ spaces have at most one point
kind: implication
hypotheses: [indiscrete, t0]
conclusion: subsingleton
status: lean
lean: subsingleton_iff_indiscreteTopology
lean_proof: subsingleton_iff_indiscreteTopology.2 inferInstance
---
## Statement

Every [indiscrete](../properties/indiscrete.md) [T₀](../properties/t0.md) space
[has at most one point](../properties/subsingleton.md).

## Proof

Let $X$ be indiscrete and T₀, and let $x, y \in X$. Every open set is
$\emptyset$ or $X$, so an open set contains $x$ if and only if it contains $y$.
Since $X$ is T₀, $x = y$. $\blacksquare$
