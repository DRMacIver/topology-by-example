---
value: true
status: lean
lean: TopologyByExample.BairePairTips.metacompact
---
Given an open cover $\mathcal U$, take all open sets $V$ of $P$ for
which $L(V)$ lies in a member of $\mathcal U$. They cover $P$ by
the definition of the base. [Baire space](../baire-space/index.md)
is metrizable, hence [paracompact](../../theorems/metrizable-implies-paracompact.md)
and therefore [metacompact](../../theorems/paracompact-implies-metacompact.md).
Choose a point-finite open refinement $\mathcal W$ covering $P$.

The sets $L(W)$ for $W\in\mathcal W$ and the singletons $\{p_n\}$
form an open refinement of $\mathcal U$ covering the extension.
At $x\in P$, only the sets $L(W)$ with $x\in W$ contain $x$.
At $p_n$, apart from its singleton, only those with $o\in W$ or
$d_n\in W$ contain $p_n$. Thus the refinement is point finite.
$\blacksquare$

In particular the space is [countably metacompact](../../theorems/metacompact-implies-countably-metacompact.md).
