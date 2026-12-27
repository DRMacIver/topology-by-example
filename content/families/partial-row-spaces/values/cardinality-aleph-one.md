---
property: cardinality-aleph-one
value: true
when: [dense, few, omega-one]
status: lean
lean: TopologyByExample.InitialRows.cardinality
lean_proof: "(TopologyByExample.InitialRows.cardinality h_dense h_few).trans h_omega_one.1"
---
There are [as many prefixes as lengths](../results/cardinality.md),
and there are $\aleph_1$ lengths. $\blacksquare$
