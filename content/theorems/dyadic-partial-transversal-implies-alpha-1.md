---
name: 'The partial transversal dichotomy implies $\alpha_1$ on dyadic compacta'
kind: implication
hypotheses: [dyadic, partial-transversal-dichotomy]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.Transversal.one_of_dyadic
lean_proof: "TopologyByExample.Alpha.Transversal.one_of_dyadic (.inr h2)"
---
## Statement

Every [dyadic compactum](../properties/dyadic.md) with the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [cube criterion](transversal-cube-dyadic.md) gives weight below
$\mathfrak b$. Hence the character is below $\mathfrak b$, which
[implies $\alpha_1$](character-bounding-number-alpha-one.md). $\blacksquare$
