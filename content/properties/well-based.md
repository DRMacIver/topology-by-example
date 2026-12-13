---
name: Well-based
role: secondary
cross_ids:
  pi-base: P000174
lean: TopologyByExample.RadialMore.WellBased X
lean_invariant: TopologyByExample.RadialMore.well_iff
forms:
  adjective: well-based
  predicate: is well-based
  negation: is not well-based
  plural: are well-based
  plural_negation: are not well-based
---
## Definition

A space is **well-based** if at every point $x$ there is a neighbourhood
base well-ordered by reverse inclusion. Equivalently, there are
neighbourhoods $U_\alpha$ of $x$ indexed by the ordinals below some
$\lambda$, with $U_\beta\subseteq U_\alpha$ for $\alpha<\beta<\lambda$,
such that every neighbourhood of $x$ contains some $U_\alpha$.
