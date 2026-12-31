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

The [weight criterion](dyadic-alpha-weight-criterion.md) bounds the
weight strictly below $\mathfrak b=\aleph_1$, so the space has a
countable base. A compact Hausdorff space is regular, and a regular
Hausdorff space with a countable base is
[metrizable](regular-t2-second-countable-implies-metrizable.md).
$\blacksquare$
