---
name: Locally simply connected
role: secondary
cross_ids:
  pi-base: P000230
lean: TopologyByExample.LocalHomotopy.LocalSimple (X)
lean_invariant: TopologyByExample.LocalHomotopy.LocalSimple.congr
forms:
  adjective: locally simply connected
  predicate: is locally simply connected
  negation: is not locally simply connected
  plural: are locally simply connected
  plural_negation: are not locally simply connected
---
## Definition

A space is **locally simply connected** if it has a basis of open
[simply connected](simply-connected.md) sets.

## Motivation

In a locally simply connected space every point has arbitrarily small [simply connected](simply-connected.md) neighbourhoods. The property holds in every [locally contractible](../theorems/locally-contractible-implies-locally-simply-connected.md) space. It implies the [$LC^1$](../theorems/locally-simply-connected-implies-lc-one.md) condition, and hence [semilocal simple connectedness](semilocally-simply-connected.md), which is the condition used in the theory of covering spaces. The [Hawaiian earring](../spaces/hawaiian-earring/index.md) does not have it.
