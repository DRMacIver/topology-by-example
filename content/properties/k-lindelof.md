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
such that every compact subset of $X$ is contained in at least one member of the family.

A space is **k-Lindelöf** if each $k$-cover has a countable
subfamily which is itself a $k$-cover.

## Motivation

The $k$-Lindelöf property strengthens the [Lindelöf](lindelof.md) property by requiring countable subcovers that still cover every compact subset at once rather than merely every point. It arises naturally in the study of function spaces with the compact-open topology, where covering properties of $k$-covers correspond to countability and tightness properties of $C_k(X)$. Every [hemicompact](hemicompact.md) space is $k$-Lindelöf, and the property sits above [$k$-Menger](k-menger.md) in the hierarchy of selection principles for $k$-covers.
