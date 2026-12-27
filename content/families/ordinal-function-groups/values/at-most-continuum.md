---
property: cardinality-at-most-c
value: true
when: [small]
status: lean
lean: TopologyByExample.OrdinalFunction.size_at_most
lean_proof: '(TopologyByExample.OrdinalFunction.size_at_most α G).mpr h_small'
---
The cardinality is
[$\aleph_\alpha$ for discrete targets](../results/discrete-size.md)
and [$(\aleph_\alpha)^{\aleph_0}$ otherwise](../results/nondiscrete-size.md).
Both are at most $\mathfrak c$ when $\aleph_\alpha\le\mathfrak c$. $\blacksquare$
