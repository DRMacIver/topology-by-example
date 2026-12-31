---
name: 'Sequential powers of regular countably compact spaces'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.sequential, ~arg1.regular, ~arg1.countably-compact, result.sequential]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.sequential_pi
lean_proof: >-
  fun _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.sequential_pi (Y := fun _ : ℕ ↦ X)
---
## Statement

The [countable power](../operators/countable-power.md) of a
[regular](../properties/regular.md)
[countably compact](../properties/countably-compact.md)
[sequential](../properties/sequential.md) space is sequential.

## Proof

Each factor is
[sequentially compact](sequential-countably-compact-implies-sequentially-compact.md).
The [binary product theorem](product-sequential-regular-countably-compact.md)
gives sequentiality of all finite subproducts by induction.
Apply the [finite subproduct test](countable-product-sequentially-compact-finite-test.md).
The argument also works for countably many different factors
satisfying the hypotheses. $\blacksquare$
