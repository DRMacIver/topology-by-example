---
property: strongly-choquet
value: true
when: [polish, continuum-bound]
status: lean
lean: TopologyByExample.ThinDeletion.choquet_full
lean_proof: 'TopologyByExample.ThinDeletion.choquet_full h_continuum_bound'
---
A [Polish space](../../../properties/polish.md) is completely
metrizable and has cardinality at most $\mathfrak c$. Indeed the
sets of basic neighbourhoods from a countable base distinguish its
points. Hence $|X|\le\kappa$, so the
[unrestricted deletion case](../results/strongly-choquet.md) applies.
$\blacksquare$
