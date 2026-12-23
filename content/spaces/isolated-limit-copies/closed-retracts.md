---
value: false
status: lean
lean: TopologyByExample.IsolatedLimitCopies.not_closedRetracts
---
Let $B=\{(e_a,0):a<0\}$ and $R=B\cup\{(\infty,0)\}$. Let $r\colon X\to X$ be the map that fixes the points of $B$ and
sends all other points to $(\infty,0)$. Then $r$ takes its values in $R$ and fixes every point of $R$.

*The map is continuous.* Let $U\subseteq X$ be open. If $(\infty,0)\notin U$, then $r^{-1}(U)\subseteq B$ consists of
isolated points and is open. If $(\infty,0)\in U$, then $X\setminus r^{-1}(U)=B\setminus U$ is finite, hence closed.

*The set $R$ is not closed.* Let $z\in Z$. Every neighbourhood of $(z,0)$ contains all but countably many of the points
$(e_a,0)$, so it meets $B$. But $(z,0)\notin R$. $\blacksquare$
