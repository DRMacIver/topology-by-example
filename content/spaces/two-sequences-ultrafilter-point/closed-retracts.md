---
value: false
status: lean
lean: TopologyByExample.UltrafilterCollapse.not_closedRetracts
---
Let $r:X\to X$ fix the points of $A\cup\{q\}$ and send $p$ and all points of $B$ to $q$. The image of $r$ is
$A\cup\{q\}$, and $r$ fixes its points.

*The map is continuous.* Let $U$ be open. If $q\notin U$, then $r^{-1}(U)=U\cap A$, which is open. If $q\in U$, then
$r^{-1}(U)$ contains $p$, $q$, all points of $B$ and all but finitely many points of $A$, so it is open.

*The image is not closed.* Every open set containing $p$ meets $A$. $\blacksquare$
