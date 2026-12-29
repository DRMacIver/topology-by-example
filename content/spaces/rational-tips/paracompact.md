---
value: true
status: lean
lean: TopologyByExample.RationalTips.paracompact
---
For an open cover $\mathcal U$, the traces $V_U=\{x:g_x\in U\}$
form an open cover of the real line. Choose a locally finite open
refinement $\mathcal W$ there, since
[metrizable spaces are paracompact](../../theorems/metrizable-implies-paracompact.md).
The sets $p^{-1}(W)$ for $W\in\mathcal W$ cover the space. They
refine $\mathcal U$ since $W\subseteq V_U$ implies $p^{-1}(W)\subseteq U$.
They are locally finite because a neighbourhood of $p(y)$ meeting only
finitely many $W$ pulls back to such a neighbourhood of $y$.
$\blacksquare$
