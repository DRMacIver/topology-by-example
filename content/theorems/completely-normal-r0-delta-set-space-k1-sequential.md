---
name: 'Completely normal $R_0$ $k_1$-spaces with the $\Delta$ property are sequential'
kind: implication
hypotheses: [r0, completely-normal, k1-space, delta-set-space]
conclusion: sequential
status: lean
lean: TopologyByExample.Alpha.sequential_of_delta
lean_proof: "@TopologyByExample.Alpha.sequential_of_delta X t h1 h2 h3 h4"
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[$R_0$](../properties/r0.md) [$k_1$-space](../properties/k1-space.md)
with [the $\Delta$ property](../properties/delta-set-space.md) is
[sequential](../properties/sequential.md).

## Proof

The Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md)
and [completely normal](kolmogorov-quotient-completely-normal.md),
hence Hausdorff. It inherits
[the $\Delta$ property](kolmogorov-quotient-delta-set-space.md),
so is [strongly KC](delta-set-space-kc-space-imply-strongly-kc.md).
It also inherits [the $k_1$ condition](kolmogorov-quotient-k1-space.md).
Thus the [strongly KC theorem](completely-normal-strongly-kc-k1-implies-sequential.md)
gives sequentiality, which [lifts back](kolmogorov-quotient-sequential.md).
$\blacksquare$
