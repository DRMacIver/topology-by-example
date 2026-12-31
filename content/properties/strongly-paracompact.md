---
name: Strongly paracompact
role: main
cross_ids:
  pi-base: P000145
lean: TopologyByExample.StronglyParacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.strong_iff
forms:
  adjective: strongly paracompact
  predicate: is strongly paracompact
  negation: is not strongly paracompact
  plural: are strongly paracompact
  plural_negation: are not strongly paracompact
---
## Definition

Every open cover of $X$ is refined by a star-finite open cover of $X$,
one in which each member meets only finitely many members.

## Motivation

Strong paracompactness asks for open refinements that are star-finite, meaning that each member meets only finitely many others. This implies [paracompactness](../theorems/strongly-paracompact-implies-paracompact.md). It holds in every [regular Lindelöf](../theorems/regular-lindelof-implies-strongly-paracompact.md) space and in every [weakly locally compact paracompact space](../theorems/paracompact-weakly-locally-compact-implies-strongly-paracompact.md). In [connected](../theorems/connected-strongly-paracompact-implies-lindelof.md) spaces it implies the Lindelöf property, because the members reached from a given one in finitely many steps are countable in number and cover the space.
