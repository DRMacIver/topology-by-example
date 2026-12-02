---
name: Closed order refinements preserve zero-dimensionality
kind: general
status: lean
lean: TopologyByExample.OrderRefinement.zeroDimensionalSpace
references:
  - {source: todorcevic-1989-partition, locator: 'p. 3, Lemma 0.1'}
---
## Statement

Let $(X,\tau)$ be zero-dimensional, and let $R$ be a reflexive transitive
relation whose graph is closed in $(X,\tau)\times(X,\tau)$.
The [order refinement](order-refinement-character.md) $(X,\tau_R)$ is
zero-dimensional.

## Proof

Each initial set $I_x$ is clopen in $\tau_R$: closedness follows by taking
the inverse image of the closed graph under $y\mapsto(y,x)$ and then
passing to the finer topology; openness is part of the definition.

Intersect an old clopen local base at $x$ with $I_x$. The resulting sets
are clopen in $\tau_R$, and the neighbourhood description of the order
refinement shows that they form a local base at $x$. Thus the refined
topology has a clopen base. $\blacksquare$
