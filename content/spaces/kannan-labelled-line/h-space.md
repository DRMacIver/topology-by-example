---
value: false
status: lean
lean: TopologyByExample.KannanRamp.not_hspace
---
Suppose $e=(h,d)$ were a homotopy unit. Put $n=\lfloor h\rfloor$.
Use the [continuous map](t2.md) $r_n:U_n\to D$ on the neighbourhood
of heights below $n+1$.

At height $h$ the inclusion of the label space $D$ is continuous.
Consequently every neighbourhood of $e$ inside $U_n$ contains a
copy of $K$ through $e$ obtained by varying a single coordinate
$j$ of $d$. Indeed, a basic product neighbourhood restricts only
finitely many coordinates. The $j$th coordinate of $r_n$ gives
a left inverse on all of $U_n$.

The space $K$ is [totally path disconnected](../kannan-rajagopalan-hart/h-space.md).
Thus the [local retraction argument](../../theorems/local-retractions-h-space-strict-unit.md)
would give $K$ a continuous multiplication with a two-sided unit.
This is [impossible](../kannan-rajagopalan-hart/h-space.md).
$\blacksquare$
