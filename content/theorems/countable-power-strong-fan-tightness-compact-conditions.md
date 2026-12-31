---
name: 'Strong fan tightness of powers under three compactness conditions'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.countable-tightness, ~arg1.core-compact, result.countable-strong-fan-tightness]
  - [~arg1.countable-tightness, ~arg1.regular, ~arg1.omega-bounded, result.countable-strong-fan-tightness]
  - [~arg1.countable-tightness, ~arg1.r1, ~arg1.pointwise-countable-type, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.fan_power_core
lean_proof: >-
  ⟨fun _ _ ↦ TopologyByExample.Alpha.CompactProducts.fan_power_core,
  fun _ _ h ↦ TopologyByExample.Alpha.CompactProducts.fan_power_bounded h,
  fun _ _ h ↦ TopologyByExample.Alpha.CompactProducts.fan_power_type h⟩
---
## Statement

The [countable power](../operators/countable-power.md) of a space
$X$ of [countable tightness](../properties/countable-tightness.md)
has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
if $X$ satisfies at least one of the following conditions.

* $X$ is [core-compact](../properties/core-compact.md).
* $X$ is [regular](../properties/regular.md) and [$\omega$-bounded](../properties/omega-bounded.md).
* $X$ is [$R_1$](../properties/r1.md) and of [pointwise countable type](../properties/pointwise-countable-type.md).

## Proof

As in the [binary product proof](product-countable-tightness-compact-conditions.md),
each hypothesis supplies the filter condition in the
[countable product theorem](countable-products-strong-fan-tightness-filter-test.md).
This also allows different factors to satisfy different conditions.
$\blacksquare$
