---
name: The γ property for ω-Lindelöf spaces of size $\aleph_1$ when $\mathfrak t>\aleph_1$
kind: implication
hypotheses: [cardinality-aleph-one, omega-lindelof]
conclusion: gamma-space
axioms: ['~tower-number-aleph-one']
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_aleph_one
---
## Statement

Assume [$\mathfrak t>\aleph_1$](../axioms/tower-number-aleph-one.md).
Every [$\omega$-Lindelöf](../properties/omega-lindelof.md) space
of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
has the [Gerlits–Nagy $\gamma$ property](../properties/gamma-space.md).

## Proof

By [Rothberger’s equivalence](pseudo-intersection-and-tower-at-aleph-one.md)
the pseudointersection number $\mathfrak p$ is greater than $\aleph_1$.
The [size criterion](omega-lindelof-below-pseudo-intersection-implies-gamma-space.md)
now gives the $\gamma$ property. $\blacksquare$
