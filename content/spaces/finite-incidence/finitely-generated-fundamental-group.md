---
value: false
status: lean
lean: TopologyByExample.FiniteIncidence.not_finitelyGenerated
---
Choose distinct real numbers $x_0,x_1,\ldots$.
For each $n\ge 2$ take the vertices $v_{x_0},v_{x_n}$ and the
two face points for $\{x_0,x_n\}$ and $\{x_0,x_1,x_n\}$.
These form a [pseudocircle](../pseudocircle/index.md).
Retract the whole space onto it by sending all other vertices to
$v_{x_0}$ and all other face points to the point for the triple.
The map preserves order, hence is continuous. It induces a surjection
on fundamental groups at $v_{x_0}$ onto an
[infinite cyclic group](../pseudocircle/results/fundamental-group.md),
since the inclusion gives a right inverse.

Every loop has finite image, since it has compact image and
[each point has a finite open neighbourhood](locally-finite.md).
Given finitely many loops at $v_{x_0}$, choose $n\ge 2$ so that
all of them miss $v_{x_n}$. They still miss it after retraction.
The remaining three points have a greatest element $v_{x_0}$, so
they form a contractible space. Indeed, the homotopy that sends
everything to $v_{x_0}$ at every positive time is continuous.
The retraction therefore kills all the given loops, so they
cannot generate the fundamental group. $\blacksquare$
