---
name: Every subspace of the real line has covering dimension at most one
kind: implication
hypotheses: [embeddable-in-real-line]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne
---
## Statement

Every space [embeddable in the real line](../properties/embeddable-in-real-line.md) has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Let $f : X \to \mathbb{R}$ be a topological embedding, and let $\{U_i\}_{i < m}$ be a finite open
cover of $X$. Choose open sets $W_i \subseteq \mathbb{R}$ with $f^{-1}(W_i) = U_i$, and put
$\Omega = \bigcup_i W_i$. Each connected component of $\Omega$ is a nonempty open interval in
$\mathbb{R}$, hence homeomorphic to $\mathbb{R}$. On $\mathbb{R}$, any finite open cover can be
refined to an open cover of order at most two by placing small open intervals around the integers
and refining the remaining compact intervals uniformly via the Lebesgue number lemma. Refining on
each connected component of $\Omega$ and pulling back along $f$ yields an open refinement of
$\{U_i\}$ of order at most two. $\blacksquare$
