---
value: true
status: lean
lean: TopologyByExample.BairePairTips.metacompact
---
Given an open cover $\mathcal U$, take all open $V\subseteq P$
for which some member of $\mathcal U$ contains $L(V)$. These sets
cover $P$, since for each $x$ we can take a basic neighbourhood of
$(x,0)$ inside a cover member. [Baire space](../baire-space/index.md)
is metrizable, hence [paracompact](../../theorems/metrizable-implies-paracompact.md)
and therefore [metacompact](../../theorems/paracompact-implies-metacompact.md).
Choose a point-finite open refinement $\mathcal W$ covering $P$.

Use $L(W)$ for each $W\in\mathcal W$, together with the singletons
$\{p_n\}$. This open cover refines $\mathcal U$. Each $(x,i)$ lies
only in sets $L(W)$ with $x\in W$, and $p_n$ lies only in its singleton
and sets $L(W)$ with $o\in W$ or $d_n\in W$. Both lists are finite.
$\blacksquare$

In particular the space is [countably metacompact](../../theorems/metacompact-implies-countably-metacompact.md).
