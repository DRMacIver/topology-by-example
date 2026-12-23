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

When its path components are open, a space is the disjoint sum of its path components, which therefore coincide with its components. This holds in every [path connected](../theorems/path-connected-implies-open-path-components.md) and in every [locally path connected](../theorems/locally-path-connected-implies-open-path-components.md) space. It implies having [open components](../theorems/open-path-components-implies-open-components.md). It is exactly what turns connectedness into path connectedness: a [connected space with open path components is path connected](../theorems/open-path-components-connected-implies-path-connected.md).
