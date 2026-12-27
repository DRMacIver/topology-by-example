---
property: closed-discrete-continuum
when: [misses, real-size]
value: true
status: lean
lean: TopologyByExample.CompactTraces.OrdinalData.obstruction
lean_proof: 'TopologyByExample.CompactTraces.OrdinalData.obstruction M h_misses (M.ch h_real_size)'
---
The patches fail to catch some uncountable set, giving a
[closed discrete subset of size $\aleph_1$](../results/closed-discrete.md).
This equals $\mathfrak c$ by the
[size of the ordinal part](../../ordinal-patches/values/cardinality-aleph-one.md). $\blacksquare$
