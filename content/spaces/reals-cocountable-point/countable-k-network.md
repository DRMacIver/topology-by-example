---
value: true
status: lean
lean: TopologyByExample.RealsCocountablePoint.countableKNetwork
---
If $K$ is compact, then $K \cap \mathbb{R}$ is compact in the ordinary real line. To see this, take any sequence in the intersection. Its arctangents have a subsequence converging to some $L \in [-\pi/2,\pi/2]$. The inverse image under arctangent of these subsequence values together with $L$ is a closed countable set $C$ in $\mathbb{R}$. It is closed in $X$ too, since its complement is an open neighbourhood of $\infty$. Thus $C \cap K$ is compact in the real line and supplies a further subsequence converging in $K \cap \mathbb{R}$.

Take all finite unions of rational-endpoint open intervals, with and without $\infty$ adjoined. This family is countable. For $K$ compact inside an open set $U$, cover $K \cap \mathbb{R}$ by finitely many of these intervals contained in $U$, and adjoin $\infty$ to their union if it belongs to $K$. $\blacksquare$
