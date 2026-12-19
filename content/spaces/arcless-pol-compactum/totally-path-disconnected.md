---
value: true
status: lean
lean: TopologyByExample.ArclessPol.totallyPathDisconnected
---
A path in one stage cannot project to a path that visits a marked point $p$ and then leaves it. On leaving, the distance from $p$ takes all sufficiently small positive values, forcing the height to oscillate between $-1$ and $1$ arbitrarily close to the time of departure. Reversing time also rules out arrival. Thus a path in $G$ meeting $b^{-1}(0)$ projects to $0$ throughout. Inductively its next projection lies in a single fibre. If it varied in an interval fibre it would pass through a rational height, which is marked, so this projection too is constant. Over every positive value the fibre of $b$ is a singleton.

Consequently the projection to $Y$ of a path in the resolution either misses or lies entirely in each cut. If it misses the whole cover it lies in the totally disconnected space $M$. Otherwise it lies in one piece, where any variation in a separating coordinate would cross a rational level. In either case the projection is constant, and each of the remaining coordinates is constant by the fibre argument. $\blacksquare$
