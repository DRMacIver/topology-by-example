---
property: cardinality-2-to-c
value: true
when: [dense, few, long]
status: lean
lean: TopologyByExample.InitialRows.cardinality
lean_proof: "(TopologyByExample.InitialRows.cardinality h_dense h_few).trans h_long.1"
---
There are [as many prefixes as lengths](../results/cardinality.md),
and there are $2^{\mathfrak c}$ lengths. $\blacksquare$
