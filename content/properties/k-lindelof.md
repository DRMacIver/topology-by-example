---
name: k-Lindelöf
role: secondary
cross_ids:
  pi-base: P000128
lean: TopologyByExample.CoverGames.CountableSubcover .compact X
lean_invariant: TopologyByExample.CoverGames.countableSubcover_iff
forms:
  adjective: k-Lindelöf
  predicate: is k-Lindelöf
  negation: is not k-Lindelöf
  plural: are k-Lindelöf
  plural_negation: are not k-Lindelöf
---
## Definition

A $k$-cover of $X$ is a family of proper open subsets of $X$
such that every compact subset of $X$ lies in a single member of the family.

A space is **k-Lindelöf** if each $k$-cover has a countable
subfamily which is itself a $k$-cover.
