---
property: cardinality-aleph-one
value: true
when: [first, discrete]
status: lean
lean: TopologyByExample.OrdinalFunction.discrete_size
lean_proof: '(TopologyByExample.OrdinalFunction.discrete_size α G).trans (congrArg Cardinal.aleph h_first)'
---
The [cardinality for discrete targets](../results/discrete-size.md)
is $\aleph_\alpha=\aleph_1$. $\blacksquare$
