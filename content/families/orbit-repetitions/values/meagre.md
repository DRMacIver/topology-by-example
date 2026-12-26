---
property: second-category
value: false
when: [meagre-orbit]
status: lean
lean: TopologyByExample.OrbitRepetition.meagre
lean_proof: 'not_not.mpr (TopologyByExample.OrbitRepetition.meagre h_meagre_orbit)'
---
Let $Q$ be a meagre orbit. The sets $p_i^{-1}(Q)$ are meagre since
each projection is continuous and [open](../results/projections.md).
Indeed the preimage of a closed nowhere dense set is closed and
cannot contain a nonempty open set. These countably many preimages
cover $R(X)$ because every tuple visits $Q$. $\blacksquare$
