---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Sweep30E1.PruferHalf.countablyMetacompactSpace
---
The *height* $h\colon P\to[0,\infty)$ with $h(x,y)=y$ and $h([a,u])=0$ is continuous, since $h(\varphi_a(u,y))=y$ for each chart $\varphi_a$.

The set $B$ of boundary points is the closed set $h^{-1}(0)$. For $a\in\mathbb R$ let $B_a=\{[a,u]:u\in\mathbb R\}$. The image of the chart at $a$ is open and meets $B$ in $B_a$, and the chart maps $\mathbb R\times\{0\}$ homeomorphically onto $B_a$. So $B$ is the topological sum of the lines $B_a$, and it is metrizable.

For $n\in\mathbb N$ the set $P_n=\{p\in P:h(p)\ge\frac1{n+1}\}$ is closed. It is contained in the upper half-plane, so it is metrizable. The sets $B$ and $P_n$ cover $P$. [Metrizable spaces are paracompact](../../theorems/metrizable-implies-paracompact.md), [paracompact spaces are metacompact](../../theorems/paracompact-implies-metacompact.md) and [metacompact spaces are countably metacompact](../../theorems/metacompact-implies-countably-metacompact.md). Since [a space that is covered by countably many closed countably metacompact subspaces is countably metacompact](../../theorems/countably-metacompact-countable-closed-cover.md), $P$ is countably metacompact. $\blacksquare$
