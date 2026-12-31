---
name: 'Coherence and well-filteredness at infinity from closed compact saturations'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.well-filtered, arg1.well-filtered]
  - [~arg1.r1, result.coherent]
  - [~arg1.r1, result.well-filtered]
  - [~arg1.kc-space, result.coherent]
  - [~arg1.kc-space, result.well-filtered]
  - [~arg1.r0, ~arg1.coherent, ~arg1.well-filtered, ~arg1.k2-space, result.coherent]
  - [~arg1.r0, ~arg1.coherent, ~arg1.well-filtered, ~arg1.k2-space, result.well-filtered]
status: lean
lean: TopologyByExample.OnePointTests.generated
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.OnePointTests.filtered_of_onePoint X t h,
  fun h ↦ (@TopologyByExample.OnePointTests.preregular X t h).1,
  fun h ↦ (@TopologyByExample.OnePointTests.preregular X t h).2,
  fun h ↦ (@TopologyByExample.OnePointTests.kc X t h).1,
  fun h ↦ (@TopologyByExample.OnePointTests.kc X t h).2,
  fun h c w k ↦ (@TopologyByExample.OnePointTests.generated X t h c w k).1,
  fun h c w k ↦ (@TopologyByExample.OnePointTests.generated X t h c w k).2⟩
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [well-filtered](../properties/well-filtered.md) then so is $X$.

Further, $X^*$ is both [coherent](../properties/coherent.md) and
well-filtered if any of the following holds.

- $X$ is [$R_1$](../properties/r1.md).
- $X$ is [KC](../properties/kc-space.md).
- $X$ is a coherent well-filtered [$R_0$](../properties/r0.md)
  [$k_2$-space](../properties/k2-space.md).

## Proof

The first assertion follows since the open subsets of $X$ are open
in $X^*$, and compact saturated subsets of $X$ stay compact and
saturated in $X^*$. For saturation, express each such set as an
intersection of open sets and include $X$ among them.

An $R_1$ space is [coherent](r1-implies-coherent.md) and
[quasi-sober](r1-implies-quasi-sober.md), hence
[well-filtered](quasi-sober-implies-well-filtered.md). A KC space is
also [coherent](kc-implies-coherent.md) and
[well-filtered](kc-implies-well-filtered.md).

In all three cases compact saturated subsets are closed. For $R_1$,
a point outside such a set is distinguishable from each of its points,
so can be separated from each of them by disjoint open sets. A finite
subcover separates it from the entire set. For KC this follows by
definition. In the third case use the
[compact Hausdorff test for compact saturated sets](r0-coherent-well-filtered-k2-weakly-locally-compact-implies-locally-relatively-compact.md).

The saturation of a compact set is compact, since any finite open
cover of the set covers its saturation. Thus its closure lies inside
a closed compact set and is compact. Apply the
[compact closure transfers](one-point-compact-closure-transfers.md).
$\blacksquare$
