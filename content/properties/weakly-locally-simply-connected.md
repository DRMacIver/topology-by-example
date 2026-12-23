---
name: Weakly locally simply connected
role: secondary
cross_ids:
  pi-base: P000231
lean: TopologyByExample.LocalHomotopy.WeakLocalSimple (X)
lean_invariant: TopologyByExample.LocalHomotopy.WeakLocalSimple.congr
forms:
  adjective: weakly locally simply connected
  predicate: is weakly locally simply connected
  negation: is not weakly locally simply connected
  plural: are weakly locally simply connected
  plural_negation: are not weakly locally simply connected
---
## Definition

A space is **weakly locally simply connected** if every point has a
[simply connected](simply-connected.md) neighbourhood, possibly the whole space.

## Motivation

Here every point has at least one [simply connected](simply-connected.md) neighbourhood. This holds in every [simply connected](../theorems/simply-connected-implies-weakly-locally-simply-connected.md) space and in every [locally simply connected](../theorems/locally-simply-connected-implies-weakly-locally-simply-connected.md) one. The property implies [semilocal simple connectedness](../theorems/weakly-locally-simply-connected-implies-semilocally-simply-connected.md), where loops in the neighbourhood need only be contractible in the whole space, and also that [path components are open](../theorems/weakly-locally-simply-connected-implies-open-path-components.md). The [Hawaiian earring](../spaces/hawaiian-earring/index.md) does not have it.
