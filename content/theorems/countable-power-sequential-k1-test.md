---
name: 'Sequentiality from the compact subspace test in a countable power'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.sequential, ~arg1.r1, ~result.k1-space, result.sequential]
  - [~arg1.sequential, ~arg1.k1-hausdorff, ~result.k1-space, result.sequential]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.sequential_coherent_pi
lean_proof: >-
  ⟨fun _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.sequential_coherent_pi (Z := fun _ : ℕ ↦ X) (fun _ ↦ .inl inferInstance),
  fun _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.sequential_coherent_pi (Z := fun _ : ℕ ↦ X) (fun _ ↦ .inr inferInstance)⟩
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) and either
[$R_1$](../properties/r1.md) or
[$k_1$-Hausdorff](../properties/k1-hausdorff.md). If the
[countable power](../operators/countable-power.md) of $X$ is a
[$k_1$-space](../properties/k1-space.md), then it is sequential.

## Proof

Let $K$ be a compact subset of the power. As in the
[binary product test](product-sequential-k1-test.md), each projection
of $K$ lies in a closed compact regular subspace $S_i$ of $X$.
These subspaces are sequential. Their product is
[sequential](countable-power-sequential-regular-countably-compact.md),
so a sequentially closed set in the power has closed trace on this
product and hence on $K$. Apply the $k_1$ hypothesis.

This also proves the result for a countable product of different
sequential factors, each satisfying one of the two separation
conditions. In particular, a countable product of sequential $R_1$
spaces of pointwise countable type is sequential, since
[pointwise countable type passes to the product](pointwise-countable-type-countable-products.md)
and [gives the compact test](r1-pointwise-countable-type-imply-k1-space.md)
there. $\blacksquare$
