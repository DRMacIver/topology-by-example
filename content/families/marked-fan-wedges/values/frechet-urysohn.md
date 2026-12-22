---
property: frechet-urysohn
value: false
status: lean
lean: TopologyByExample.MarkedFanWedge.Fans.not_frechet
---
In $X$ take a closed neighbourhood $K$ of $z$ missing $x$.
Let $A$ consist of the copies of $K∖\{z\}$. Each mark is in
$\overline A$ since $z$ is nonisolated, so $p∈\overline A$ too.
A sequence in $A$ tending to $p$ must visit each copy only
finitely often, since the copy of $K$ is closed and misses $p$.
But then its range is closed, having finite traces and missing
$p$ and all the marks. $\blacksquare$
