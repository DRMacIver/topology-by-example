---
name: 'Separation conditions giving weak local compactness from fan tightness at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.countable-fan-tightness, ~arg1.kc-space, ~arg1.pointwise-countable-type, arg1.weakly-locally-compact]
  - [~result.countable-fan-tightness, ~arg1.r0, ~arg1.coherent, ~arg1.well-filtered, ~arg1.k2-space, ~arg1.pointwise-countable-type, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.OnePointTests.local_of_fan
lean_proof: >-
  ⟨fun h k ↦ @TopologyByExample.OnePointTests.fan_kc X t h k,
  fun h r c w k ↦ @TopologyByExample.OnePointTests.fan_generated X t h r c w k⟩
---
## Statement

Suppose $X$ has [pointwise countable type](../properties/pointwise-countable-type.md)
and its [one-point compactification](../operators/one-point-compactification.md)
has [countable fan tightness](../properties/countable-fan-tightness.md).
Then $X$ is [weakly locally compact](../properties/weakly-locally-compact.md)
under either of the following hypotheses.

* $X$ is a [KC space](../properties/kc-space.md).
* $X$ is a [coherent](../properties/coherent.md)
  [well-filtered](../properties/well-filtered.md)
  [$R_0$](../properties/r0.md) [$k_2$-space](../properties/k2-space.md).

## Proof

In a KC space compact sets are closed. In the second case every compact
set lies in its compact saturation, which is
[closed](r0-coherent-well-filtered-k2-weakly-locally-compact-implies-locally-relatively-compact.md).
Again compact sets have compact closure. Apply the
[compact neighbourhood test](one-point-fan-tightness-compact-neighbourhood-test.md).
$\blacksquare$
