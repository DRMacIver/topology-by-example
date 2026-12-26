---
name: The missing ordinary points
order: 6
status: lean
lean: TopologyByExample.UltrafilterIntervals.Domain.connectedSpace_iff
---
## Statement

The space $Y(U)$ is nonempty and connected if and only if $U$ is an
interval.

## Proof

*Intervals.* When $U$ is an interval its ordinary copy is nonempty and
connected. It is [dense](neighbourhoods.md) in $Y(U)$, since the latter
is open in $Y$. A separation of $Y(U)$ would therefore restrict to
a separation of the interval.

*Gaps.* If $U$ omits $x$ between two of its points, the two open sets
$Y((-\infty,x))$ and $Y((x,\infty))$ meet $Y(U)$ in a separation.
The first contains $F^-(x)$ and the second contains $F^+(x)$. They
are disjoint and together omit only the ordinary $x$. $\blacksquare$
