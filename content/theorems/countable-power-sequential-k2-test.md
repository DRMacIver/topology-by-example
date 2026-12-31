---
name: 'Sequentiality from compact generation in a countable power'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.sequential, ~arg1.weak-hausdorff, ~result.k2-space, result.sequential]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.sequential_generated_pi
lean_proof: >-
  fun _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.sequential_generated_pi (Z := fun _ : ℕ ↦ X) (fun _ ↦ .inr inferInstance)
---
## Statement

If a [sequential](../properties/sequential.md)
[weak Hausdorff](../properties/weak-hausdorff.md) space has
[compactly generated](../properties/k2-space.md)
[countable power](../operators/countable-power.md), then its
countable power is sequential.

## Proof

For a continuous map from a compact Hausdorff space into the power,
each projected image is a closed
[compact Hausdorff subspace](weak-hausdorff-compact-hausdorff-image.md)
of the factor. Each such image inherits sequentiality.
The product of the images is
[sequential](countable-power-sequential-regular-countably-compact.md).
The trace of a sequentially closed set on that product is therefore
closed, so its preimage under the original map is closed.
The conclusion follows from compact generation. $\blacksquare$
