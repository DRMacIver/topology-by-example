---
name: Weakly locally contractible
role: secondary
cross_ids:
  pi-base: P000224
lean: TopologyByExample.LocalHomotopy.WeakLocalContractible (X)
lean_invariant: TopologyByExample.LocalHomotopy.WeakLocalContractible.congr
forms:
  adjective: weakly locally contractible
  predicate: is weakly locally contractible
  negation: is not weakly locally contractible
  plural: are weakly locally contractible
  plural_negation: are not weakly locally contractible
---
## Definition

A space is **weakly locally contractible** if each point has a
[contractible](contractible.md) neighbourhood. The neighbourhood need
not be open, and it can be the whole space.

## Motivation

Weak local contractibility relaxes
[local contractibility](locally-contractible.md) by requiring only a single
[contractible](contractible.md) neighbourhood at each point rather than
arbitrarily small ones. Every contractible space is automatically weakly locally
contractible, while the condition still guarantees a local contraction around
every point.
