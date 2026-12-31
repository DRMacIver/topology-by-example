---
name: 'Completely normal $\sigma$-discrete $R_0$ $k_1$-spaces are sequential'
kind: implication
hypotheses: [r0, sigma-discrete, completely-normal, k1-space]
conclusion: sequential
status: lean
lean: TopologyByExample.Alpha.sequential_of_discrete_r0
lean_proof: "@TopologyByExample.Alpha.sequential_of_discrete_r0 X t h1 h2 h3 h4"
---
## Statement

Every [completely normal](../properties/completely-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) [$k_1$-space](../properties/k1-space.md)
is
[sequential](../properties/sequential.md).

## Proof

The space is [completely regular](normal-r0-implies-completely-regular.md)
and thus has [countable tightness](r1-k1-sigma-discrete-countable-tightness.md).
The Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md),
[completely normal](kolmogorov-quotient-completely-normal.md) and
[$\sigma$-discrete](kolmogorov-quotient-sigma-discrete.md). It inherits
[countable tightness](kolmogorov-quotient-countable-tightness.md) and
[the $k_1$ condition](kolmogorov-quotient-k1-space.md). Thus the
[$T_1$ theorem](completely-normal-sigma-discrete-k1-implies-sequential.md)
gives sequentiality, which [lifts back](kolmogorov-quotient-sequential.md).
$\blacksquare$
