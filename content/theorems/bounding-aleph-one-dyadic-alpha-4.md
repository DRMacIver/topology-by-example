---
name: 'If $\mathfrak b=\aleph_1$, dyadic $\alpha_4$ spaces are metrizable'
kind: implication
hypotheses: [dyadic, alpha-4]
conclusion: metrizable
axioms: [bounding-number-aleph-one]
status: lean
lean: TopologyByExample.CompactHausdorff.metrizable_of_dyadic_alphaFour
lean_proof: "@TopologyByExample.CompactHausdorff.metrizable_of_dyadic_alphaFour X t h1 h2 a1"
---
## Statement

Assume [the bounding number is $\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [dyadic](../properties/dyadic.md) space having
[$\alpha_4$](../properties/alpha-4.md) is
[metrizable](../properties/metrizable.md).

## Proof

A nonmetrizable dyadic space contains a copy of the
[Cantor cube $2^{\omega_1}$](../spaces/cantor-cube-omega-one/index.md)
by the [dyadic embedding argument](small-weight-or-dyadic-metrizability.md).
This cube fails $\alpha_4$ by the
[bounding number criterion for powers](power-alpha-properties.md).
But $\alpha_4$ passes to every subspace, since the witnessing set
lies in the union of the given sets. $\blacksquare$
