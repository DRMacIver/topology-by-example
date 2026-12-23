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

A $k$-cover is a cover by proper open subsets in which every compact set lies in some member. The $k$-Lindelöf property asks for countable subcovers of the same kind, and strengthens both the [Lindelöf](../theorems/k-lindelof-implies-lindelof.md) and the [$\omega$-Lindelöf](../theorems/k-lindelof-implies-omega-lindelof.md) properties. Every [second countable](../theorems/second-countable-implies-k-lindelof.md) space has it, and so does every [$k$-Menger](../theorems/k-menger-implies-k-lindelof.md) space. The [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is Lindelöf but not $k$-Lindelöf.
