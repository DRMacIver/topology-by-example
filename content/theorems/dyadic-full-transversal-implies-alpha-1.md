---
name: 'The full transversal dichotomy implies $\alpha_1$ on dyadic compacta'
kind: implication
hypotheses: [dyadic, full-transversal-dichotomy]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.Transversal.one_of_dyadic
lean_proof: "TopologyByExample.Alpha.Transversal.one_of_dyadic (.inl h2)"
---
## Statement

Every [dyadic compactum](../properties/dyadic.md) with the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [cube criterion](transversal-cube-dyadic.md) gives weight below
$\mathfrak b$. Hence the character is below $\mathfrak b$, which
[implies $\alpha_1$](character-bounding-number-alpha-one.md). $\blacksquare$
