---
name: 'Dyadic $\alpha_4$ spaces have weight at most continuum'
kind: implication
hypotheses: [dyadic, alpha-4]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_weight_of_four
lean_proof: "@TopologyByExample.CompactHausdorff.dyadic_weight_of_four X t h1 h2"
---
## Statement

Every [dyadic](../properties/dyadic.md) space satisfying
[$\alpha_4$](../properties/alpha-4.md) has
[weight at most continuum](../properties/weight-at-most-c.md).

## Proof

The [weight criterion](dyadic-alpha-weight-criterion.md) bounds the
weight strictly below $\mathfrak b$, and
[$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md). In particular,
the space is [separable](dyadic-weight-at-most-c-implies-separable.md).
$\blacksquare$
