---
value: true
status: lean
lean: TopologyByExample.RationalTips.sigmaLocallyCompact
---
For compact $K\subseteq\mathbb R$, let $\mathcal U$ be an open cover
of $p^{-1}(K)$. The sets $\{x:g_x\in U\}$ with $U\in\mathcal U$
form an open cover of $K$. Choose a finite subcover. Its corresponding
members of $\mathcal U$ cover $p^{-1}(K)$, since each member containing
$g_x$ contains all of $p^{-1}(\{x\})$. Thus $p^{-1}(K)$ is compact.

The inverse images of $[-n,n]$ for $n\in\mathbb N$ cover the space,
and each lies in the interior of the next by continuity of $p$.
This is a [compact exhaustion](../../properties/sigma-locally-compact.md).
$\blacksquare$
