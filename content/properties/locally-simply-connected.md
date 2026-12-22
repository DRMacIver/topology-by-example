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

Local simple connectedness requires arbitrarily small open neighbourhoods of every point to be [path connected](path-connected.md) and have trivial fundamental group. It is a standard local hypothesis in covering-space theory: together with [connectedness](connected.md), it guarantees the existence of a universal covering space and the Galois correspondence between covering spaces and subgroups of the fundamental group. It sits between [local contractibility](locally-contractible.md) and [semilocal simple connectedness](semilocally-simply-connected.md).
