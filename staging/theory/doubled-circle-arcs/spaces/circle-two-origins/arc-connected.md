---
value: true
status: lean
lean: TopologyByExample.WithOrigins.arcConnectedSpace_circle
---
Two points with different projections onto the circle lie in a common sheet.
In that sheet they can be joined by an injective path since the
[circle is arc connected](../circle/arc-connected.md).

For the two origins, start at one and travel once around the circle, ending
at the other. More explicitly, for $0\leq t<1$ take the point over
$e^{2\pi i t}$ on the first sheet, and at $t=1$ take the second origin.
Near $t=1$ this agrees with $e^{2\pi i t}$ on the second sheet, so the map
is continuous there as well. The points for $0\leq t<1$ are distinct, and
the second origin lies outside the first sheet. Thus this path is injective.
$\blacksquare$
