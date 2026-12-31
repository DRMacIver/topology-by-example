---
name: 'Dyadic $\alpha_4$ spaces have $\alpha_1$'
kind: implication
hypotheses: [dyadic, alpha-4]
conclusion: alpha-1
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_one_of_four
lean_proof: "@TopologyByExample.CompactHausdorff.dyadic_one_of_four X t h1 h2"
---
## Statement

Every [dyadic](../properties/dyadic.md) space satisfying
[$\alpha_4$](../properties/alpha-4.md) also satisfies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

By the [weight criterion](dyadic-alpha-weight-criterion.md), both
properties are equivalent on dyadic compacta to weight below the
bounding number. $\blacksquare$
