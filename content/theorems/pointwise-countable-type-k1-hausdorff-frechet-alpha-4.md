---
name: '$k_1$-Hausdorff Fréchet–Urysohn spaces of pointwise countable type have $\alpha_4$'
kind: implication
hypotheses: [k1-hausdorff, frechet-urysohn, pointwise-countable-type]
conclusion: alpha-4
status: lean
lean: TopologyByExample.Alpha.CompactProducts.four_of_type
---
## Statement

Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_4$](../properties/alpha-4.md).

## Proof

Apply the [compact subspace test](pointwise-countable-type-compact-alpha-test.md).
Each compact subspace is Hausdorff and therefore regular. It inherits
the Fréchet–Urysohn property, so it is
[strongly Fréchet–Urysohn](regular-countably-compact-frechet-urysohn-implies-strongly-frechet-urysohn.md)
and hence [has $\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).
$\blacksquare$
