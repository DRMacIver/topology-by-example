---
property: separable-compression
when: [selective, many]
value: false
status: lean
lean: TopologyByExample.IsolatedTwins.Data.compression_iff
lean_proof: 'fun h ↦ h_many ((TopologyByExample.IsolatedTwins.Data.compression_iff D h_selective).mp h)'
---
The [coincidence theorem](../results/collapse.md) rules out
a continuous injection into a separable metrizable space, since
such a space has a countable base and $A$ is uncountable. $\blacksquare$
