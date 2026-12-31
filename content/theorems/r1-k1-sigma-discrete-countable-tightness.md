---
name: '$\sigma$-discrete $R_1$ $k_1$-spaces have countable tightness'
kind: implication
hypotheses: [r1, k1-space, sigma-discrete]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.Alpha.tight_of_discrete
lean_proof: "@TopologyByExample.Alpha.tight_of_discrete X t h1 h2 h3"
---
## Statement

Every [$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_1$](../properties/r1.md) [$k_1$-space](../properties/k1-space.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

Its Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md)
and [$\sigma$-discrete](kolmogorov-quotient-sigma-discrete.md),
so is [strongly KC](sigma-discrete-kc-space-imply-strongly-kc.md).
It also inherits [the $k_1$ condition](kolmogorov-quotient-k1-space.md).
These two properties [give countable tightness](k1-space-strongly-kc-implies-countable-tightness.md),
which [lifts back](kolmogorov-quotient-countable-tightness.md).
$\blacksquare$
