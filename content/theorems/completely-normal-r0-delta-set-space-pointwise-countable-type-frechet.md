---
name: 'Completely normal $R_0$ $\Delta$-spaces of pointwise countable type are Fréchet–Urysohn'
kind: implication
hypotheses: [r0, completely-normal, delta-set-space, pointwise-countable-type]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.frechet_of_delta_type
lean_proof: "@TopologyByExample.Alpha.frechet_of_delta_type X t h1 h2 h3 h4"
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[$R_0$](../properties/r0.md)
[$\Delta$-space](../properties/delta-set-space.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md)
and [completely normal](kolmogorov-quotient-completely-normal.md),
hence Hausdorff. It inherits
[the $\Delta$ property](kolmogorov-quotient-delta-set-space.md),
so is [strongly KC](delta-set-space-kc-space-imply-strongly-kc.md).
It also inherits
[pointwise countable type](kolmogorov-quotient-pointwise-countable-type.md).
The [strongly KC theorem](completely-normal-strongly-kc-pointwise-countable-type-frechet.md)
gives Fréchet selection in the quotient and hence
[in the original space](kolmogorov-quotient-frechet-urysohn.md).
$\blacksquare$
