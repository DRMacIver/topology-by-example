---
name: '$R_1$ $k_1$-spaces with the $\Delta$ property have countable tightness'
kind: implication
hypotheses: [r1, k1-space, delta-set-space]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.Alpha.tight_of_delta
lean_proof: "@TopologyByExample.Alpha.tight_of_delta X t h1 h2 h3"
---
## Statement

Every [$R_1$](../properties/r1.md) [$k_1$-space](../properties/k1-space.md)
with [the $\Delta$ property](../properties/delta-set-space.md) has
[countable tightness](../properties/countable-tightness.md).

## Proof

Its Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md)
and [a $\Delta$-space](kolmogorov-quotient-delta-set-space.md),
so is [strongly KC](delta-set-space-kc-space-imply-strongly-kc.md).
It also inherits [the $k_1$ condition](kolmogorov-quotient-k1-space.md).
These two properties [give countable tightness](k1-space-strongly-kc-implies-countable-tightness.md),
which [lifts back](kolmogorov-quotient-countable-tightness.md).
$\blacksquare$
