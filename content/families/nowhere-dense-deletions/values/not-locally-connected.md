---
property: locally-connected
value: false
when: [polish, crowded, nonempty, continuum-bound]
status: lean
lean: TopologyByExample.ThinDeletion.no_local
---
At any point $p$ take the
[open neighbourhoods](../results/shells.md) $V_n$ with
intersection $\{p\}$ and nowhere dense union of frontiers $E$.
The nonempty crowded Polish space $X$ is uncountable by
the Baire theorem. By [cardinality](cardinality-c.md),
$E$ may be deleted, giving a refined open neighbourhood of
$p$. Within this neighbourhood each $V_n$ has clopen trace
since its frontier is missing. Any connected subset containing
$p$ [lies in every such trace](../../../theorems/preconnected-subset-clopen.md)
and hence equals $\{p\}$. But $p$ is
[not isolated](not-has-isolated-point.md). $\blacksquare$
