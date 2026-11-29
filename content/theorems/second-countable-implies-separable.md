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

Let $\mathcal{B}$ be a countable base of $X$. For each nonempty $B \in
\mathcal{B}$ choose a point $x_B \in B$, and let $D$ be the set of these points.
Then $D$ is countable. We show that it is dense. A nonempty open set $U$ is a
union of members of $\mathcal{B}$, at least one of which is nonempty, say $B$.
Then $x_B \in B \subseteq U$, so $U$ meets $D$. $\blacksquare$
