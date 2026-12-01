---
value: true
status: lean
lean: TopologyByExample.TychonoffCorkscrew.scatteredSpace
references:
  - {source: steen-seebach-2e, locator: 'Examples 90–91, item 7'}
---
Each [closed plank quadrant](results/closed-plank.md) is
[scattered](../deleted-tychonoff-plank/scattered.md). A nonempty subset
of a finite union of these closed quadrants has an isolated point.
Indeed, if the subset lies in the first quadrant, use scatteredness
there. Otherwise intersect it with the open complement of that quadrant
and proceed by induction. An isolated point of this open part is
isolated in the original subset.

Every ordinary point represented in $P_n$ has an open neighbourhood in
the union of $P_{n-1},P_n,P_{n+1}$. Before gluing, the union of these three
planks is open and contains the entire fibre. The complement of the image
of its complement is an open neighbourhood after gluing, since the
[quotient map is closed](regular.md). Thus any subset meeting an ordinary
plank has a nonempty relatively open part to which the finite-union
argument applies. A subset consisting only of ends is finite and
discrete in the Hausdorff space. $\blacksquare$
