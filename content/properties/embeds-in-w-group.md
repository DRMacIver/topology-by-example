---
name: Embeds in a topological $W$-group
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000186
lean: TopologyByExample.EmbedsInWGroup X
lean_invariant: TopologyByExample.EmbedsInWGroup.invariant
forms:
  noun: an embedding in a topological $W$-group
  predicate: embeds in a topological $W$-group
  negation: does not embed in a topological $W$-group
  plural: embed in topological $W$-groups
  plural_negation: do not embed in topological $W$-groups
---
## Definition

A space **embeds in a topological $W$-group** if it is homeomorphic to a subspace of a [topological group](admits-topological-group-structure.md) that is a [$W$-space](w-space.md).

## Motivation

A [$W$-space](../theorems/embeds-in-w-group-implies-w-space.md) is defined by a convergence game at each point, and every space that embeds in a topological group with this property is itself a [completely regular](../theorems/embeds-in-w-group-implies-completely-regular.md) $W$-space. Asking for the embedding is stronger: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is a completely regular $W$-space with no such embedding. For [compact](compact.md) spaces it implies being [proximal](../theorems/compact-embeds-in-w-group-implies-proximal.md), and it holds in every [Corson compact](../theorems/corson-compact-implies-embeds-in-w-group.md) space.
