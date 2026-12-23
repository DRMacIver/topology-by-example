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

Here every point has at least one [contractible](contractible.md) neighbourhood. This holds in every [contractible](../theorems/contractible-implies-weakly-locally-contractible.md) space and in every [locally contractible](../theorems/locally-contractible-implies-weakly-locally-contractible.md) one. It says little about small neighbourhoods: the [comb space](../spaces/comb-space/index.md) is contractible, but not locally contractible. The property implies being [semilocally contractible](../theorems/weakly-locally-contractible-implies-semilocally-contractible.md) and [weakly locally simply connected](../theorems/weakly-locally-contractible-implies-weakly-locally-simply-connected.md).
