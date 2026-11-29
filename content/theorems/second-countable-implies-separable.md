---
name: Second countable spaces are separable
kind: implication
hypotheses: [second-countable]
conclusion: separable
axioms: []
status: lean
lean: instance
cross_ids:
  pi-base: [T000011, T000093, T000271, T000440]
  mathlib: TopologicalSpace.SecondCountableTopology.to_separableSpace
references:
  - {source: pi-base, locator: T000271, note: "start of the route through networks"}
---
## Statement

Every second countable space is separable.

## Proof

Let $\mathcal{B}$ be a countable base of $X$. Choose a point $x_B \in B$ for
each nonempty $B \in \mathcal{B}$, and let $D$ be the set of these points; $D$
is countable. A nonempty open set $U$ is a union of members of $\mathcal{B}$,
at least one of them nonempty, say $B$; then $x_B \in B \subseteq U$. So $D$
meets every nonempty open set and is dense. $\blacksquare$

(Alternatively, through networks: a base is a $k$-network, hence a network,
and a space with a countable network is separable.)
