---
name: Closed order refinements preserve zero-dimensionality
kind: general
status: lean
lean: TopologyByExample.OrderRefinement.zeroDimensionalSpace
references:
  - {source: todorcevic-1989-partition, locator: 'p. 3, Lemma 0.1'}
---
## Statement

Let $(X, \tau)$ be a [zero-dimensional](../properties/zero-dimensional.md) space, and let $R$ be a reflexive transitive relation on $X$ whose graph is closed in $(X, \tau) \times (X, \tau)$. Then the [order refinement](order-refinement-character.md) $(X, \tau_R)$ is zero-dimensional.

## Proof

For each $x \in X$, the initial set $I_x = \{y \in X : y R x\}$ is closed in $\tau$, being the preimage of the closed graph of $R$ under $y \mapsto (y, x)$, and hence closed in the finer topology $\tau_R$; it is also open in $\tau_R$ by definition, so $I_x$ is clopen in $\tau_R$.

Let $\mathcal{B}_x$ be a local base of $\tau$-clopen neighbourhoods of $x$. Because $\tau_R$ is finer than $\tau$, each set $B \cap I_x$ ($B \in \mathcal{B}_x$) is clopen in $\tau_R$. By the [neighbourhood description of $\tau_R$](order-refinement-character.md), every $\tau_R$-neighbourhood of $x$ contains $V \cap I_x$ for some $\tau$-neighbourhood $V$ of $x$, and hence contains $B \cap I_x$ for some $B \in \mathcal{B}_x$. Thus $(X, \tau_R)$ has a clopen base. $\blacksquare$
