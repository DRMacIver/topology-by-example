---
name: Open path components
role: secondary
cross_ids:
  pi-base: P000233
lean: TopologyByExample.LocalHomotopy.OpenPathComponents (X)
lean_invariant: TopologyByExample.LocalHomotopy.OpenPathComponents.congr
definition_note:
  note: Each path connected neighbourhood lies in the path component of its centre.
  lean: [TopologyByExample.LocalHomotopy.paths_iff]
forms:
  noun: open path components
  predicate: has open path components
  negation: does not have open path components
  plural: have open path components
  plural_negation: do not have open path components
---
## Definition

A space has **open path components** if each of its path components is open.
Equivalently, each point has a [path connected](path-connected.md) neighbourhood.
Indeed, any such neighbourhood lies in the path component of the point,
and conversely an open path component is itself such a neighbourhood.

## Motivation

Having open path components ensures that path components and connected components coincide, and that the space decomposes as the topological disjoint union of its path components. It is strictly weaker than [local path connectedness](locally-path-connected.md) and implies having [open components](open-components.md). In particular, any [connected](connected.md) space with open path components is [path connected](path-connected.md).
