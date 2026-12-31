---
name: 'Fan tightness and all five $\alpha$-properties for hemicompact countably paracompact spaces at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.hemicompact, ~arg1.countably-paracompact, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.hemicompact, ~arg1.countably-paracompact, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.hemicompact, ~arg1.countably-paracompact, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.hemicompact, ~arg1.countably-paracompact, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.hemicompact, ~arg1.countably-paracompact, ~arg1.alpha-4, result.alpha-4]
  - [~arg1.hemicompact, ~arg1.countably-paracompact, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.hemicompact, ~arg1.countably-paracompact, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.OnePointTests.base_paracompact
lean_proof: >-
  ⟨fun h c ↦ (@TopologyByExample.OnePointTests.base_paracompact X t h c).alpha .one,
  fun h c ↦ (@TopologyByExample.OnePointTests.base_paracompact X t h c).alpha .half,
  fun h c ↦ (@TopologyByExample.OnePointTests.base_paracompact X t h c).alpha .two,
  fun h c ↦ (@TopologyByExample.OnePointTests.base_paracompact X t h c).alpha .three,
  fun h c ↦ (@TopologyByExample.OnePointTests.base_paracompact X t h c).alpha .four,
  fun h c ↦ (@TopologyByExample.OnePointTests.base_paracompact X t h c).fan .fin,
  fun h c ↦ (@TopologyByExample.OnePointTests.base_paracompact X t h c).fan .one⟩
---
## Statement

Let $X$ be [hemicompact](../properties/hemicompact.md) and
[countably paracompact](../properties/countably-paracompact.md).
Each of the following passes from $X$ to its
[one-point compactification](../operators/one-point-compactification.md).

* [$\alpha_1$](../properties/alpha-1.md),
  [$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
  [$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md).
* [Countable fan tightness](../properties/countable-fan-tightness.md)
  and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

The closure of a compact set is
[countably compact](countably-paracompact-compact-closure-countably-compact.md).
Hemicompactness makes the whole space [$\sigma$-compact](hemicompact-implies-sigma-compact.md)
and therefore Lindelöf. Thus the closed subspace in question is Lindelöf
and hence [compact](lindelof-countably-compact-implies-compact.md).
The [countable base test at infinity](one-point-countable-base-compact-closure.md)
gives all the conclusions. $\blacksquare$
