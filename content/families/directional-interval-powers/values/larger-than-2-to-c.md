---
property: cardinality-at-most-2-to-c
value: false
when: [large]
status: lean
lean: TopologyByExample.DirectionalInterval.not_cardinality_bound
lean_proof: 'TopologyByExample.DirectionalInterval.not_cardinality_bound h_large'
---
By the [formula for infinite powers](../results/infinite-cardinality.md)
and Cantor's theorem,
$|D^I|=2^{|I|}>|I|\ge 2^{\mathfrak c}$. $\blacksquare$
