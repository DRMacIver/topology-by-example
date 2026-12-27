---
property: countably-paracompact
value: true
when: [second-countable, metrizable]
status: lean
lean: TopologyByExample.HomogeneousSigma.countablyParacompact
---
For a countable open cover $\mathcal U$ take a
[retraction](../results/preserved-sets.md) $e_Ep_E$ preserving the
complement of every member. Then
$p_E^{-1}(e_E^{-1}(U))\subseteq U$ for $U\in\mathcal U$.
Refine the cover by the $e_E^{-1}(U)$ of the metrizable power $X^E$
to a locally finite open cover by
[paracompactness](../../../theorems/metrizable-implies-paracompact.md).
Its inverse images under $p_E$ form a locally finite open refinement
of $\mathcal U$. $\blacksquare$
