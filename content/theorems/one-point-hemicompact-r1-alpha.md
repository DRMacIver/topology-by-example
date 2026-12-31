---
name: 'Fan tightness and all five $\alpha$-properties for hemicompact $R_1$ spaces at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.hemicompact, ~arg1.r1, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.hemicompact, ~arg1.r1, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.hemicompact, ~arg1.r1, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.hemicompact, ~arg1.r1, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.hemicompact, ~arg1.r1, ~arg1.alpha-4, result.alpha-4]
  - [~arg1.hemicompact, ~arg1.r1, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.hemicompact, ~arg1.r1, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.OnePointTests.base_preregular
lean_proof: >-
  ⟨fun h r ↦ (@TopologyByExample.OnePointTests.base_preregular X t h r).alpha .one,
  fun h r ↦ (@TopologyByExample.OnePointTests.base_preregular X t h r).alpha .half,
  fun h r ↦ (@TopologyByExample.OnePointTests.base_preregular X t h r).alpha .two,
  fun h r ↦ (@TopologyByExample.OnePointTests.base_preregular X t h r).alpha .three,
  fun h r ↦ (@TopologyByExample.OnePointTests.base_preregular X t h r).alpha .four,
  fun h r ↦ (@TopologyByExample.OnePointTests.base_preregular X t h r).fan .fin,
  fun h r ↦ (@TopologyByExample.OnePointTests.base_preregular X t h r).fan .one⟩
---
## Statement

Suppose $X$ is [hemicompact](../properties/hemicompact.md) and
[$R_1$](../properties/r1.md). Each of
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md), [$\alpha_4$](../properties/alpha-4.md),
[countable fan tightness](../properties/countable-fan-tightness.md)
and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
passes from $X$ to its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

In an $R_1$ space a point in the closure of a compact set is
indistinguishable from some member of that set. Otherwise disjoint
open neighbourhoods and a finite subcover would separate the point
from the whole set. Consequently every open cover of the closure has
a finite subfamily covering the original set and thus the closure too.
Apply the [countable base test at infinity](one-point-countable-base-compact-closure.md).
$\blacksquare$
