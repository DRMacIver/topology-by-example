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

Weak local simple connectedness relaxes
[local simple connectedness](locally-simply-connected.md) by asking only for a
single [simply connected](simply-connected.md) neighbourhood at each point
rather than a neighbourhood base of such sets. It implies
[semilocal simple connectedness](semilocally-simply-connected.md) and holds
automatically for every simply connected space, separating the local existence
of simply connected neighbourhoods from arbitrarily small ones.
