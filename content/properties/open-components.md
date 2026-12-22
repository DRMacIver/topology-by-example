---
name: Open components
role: secondary
cross_ids:
  pi-base: P000234
lean: TopologyByExample.LocalHomotopy.OpenComponents (X)
lean_invariant: TopologyByExample.LocalHomotopy.OpenComponents.congr
definition_note:
  note: Each connected neighbourhood lies in the component of its centre.
  lean: [TopologyByExample.LocalHomotopy.components_iff]
forms:
  noun: open components
  predicate: has open components
  negation: does not have open components
  plural: have open components
  plural_negation: do not have open components
---
## Definition

A space has **open components** if each of its components is open.
Equivalently, each point has a [connected](connected.md) neighbourhood.
Indeed, any such neighbourhood lies in the component of the point,
and conversely an open component is itself such a neighbourhood.

## Motivation

Having open components means that a space decomposes as the topological disjoint union of its connected components. It is strictly weaker than [local connectedness](locally-connected.md), which requires a neighbourhood basis of connected sets rather than a single connected neighbourhood at each point, and is implied by having [open path components](open-path-components.md). It is the exact condition needed to reduce questions about a space to its connected components.
