---
name: 'Monotonically normal strategically $k$-Menger spaces satisfy the full transversal dichotomy'
kind: implication
hypotheses: [monotonically-normal, strategically-k-menger]
conclusion: full-transversal-dichotomy
status: lean
lean: TopologyByExample.AlphaMonotone.transversal
lean_proof: "(TopologyByExample.AlphaMonotone.transversal h2).1"
---
## Statement

Every [monotonically normal](../properties/monotonically-normal.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md)
space satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).

## Proof

Apply the [theorem for continuous injections](transversal-monotone-image.md)
to the identity map. $\blacksquare$
