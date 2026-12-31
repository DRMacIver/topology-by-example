---
name: 'Strong Fréchet–Urysohn selection in compactly coherent powers of $\alpha_3$ spaces'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.frechet-urysohn, ~arg1.k1-hausdorff, ~arg1.pointwise-countable-type, ~arg1.alpha-3, ~result.k1-space, result.strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.strong_coherent_pi
lean_proof: >-
  fun _ _ h _ _ ↦ TopologyByExample.Alpha.CompactProducts.strong_coherent_pi (Z := fun _ : ℕ ↦ X) (fun _ ↦ h)
---
## Statement

Let $X$ be [$k_1$-Hausdorff](../properties/k1-hausdorff.md),
[Fréchet–Urysohn](../properties/frechet-urysohn.md) and of
[pointwise countable type](../properties/pointwise-countable-type.md),
with [$\alpha_3$](../properties/alpha-3.md).
If its [countable power](../operators/countable-power.md) is a
[$k_1$-space](../properties/k1-space.md), then this power is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

The power [has pointwise countable type](countable-power-pointwise-countable-type.md).
Every compact subspace embeds in the product of its coordinate
projections. Each projection is compact Hausdorff, Fréchet–Urysohn
and [inherits $\alpha_3$](alpha-properties-hereditary.md).
By the [countable product theorem](countable-products-alpha-3-frechet-mixed.md),
the product of the projections is Fréchet–Urysohn. Hence so is
the compact subspace. Apply the
[compact subspace test](pointwise-countable-type-compact-frechet-test.md)
to the whole power. It [retains $\alpha_3$](countable-products-alpha-2-3.md)
and therefore $\alpha_4$, so
[strong selection follows](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).
$\blacksquare$
