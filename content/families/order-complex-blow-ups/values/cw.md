---
property: cw-complex
value: true
status: lean
lean: TopologyByExample.BlowUp.Examples.cw
lean_proof: TopologyByExample.BlowUp.Examples.cw k r
---
A strict increase of pairs strictly increases $\#A+\#C$, which runs
from $2$ to at most $d+2$ since $A\cup C\ne V$. To attain every
value, take $A=\{p\}$ for $p\in P$ and choose an unused vertex $g$.
Let $C$ run through the nonempty initial segments of an enumeration
of $V\setminus\{p,g\}$. Its complement contains $g$ so is a nonface.
This gives a $d$-simplex of greatest possible dimension.

Retain every open simplex of $M$ except the chosen open $d$-simplex.
Add the [cells of the exceptional projective space](../../complex-projective-spaces/values/cw.md).
Choose a unit vector $s$ such that $b(s)$ is a vertex, and use
$[0:s]$ as the vertex in the projective cell structure by a linear
change of coordinates. The radius with $u=s$ and $0<t<1$ supplies
one open $1$-cell. The remaining points have $0<t<1$ and $u\ne s$,
so form an open $d$-cell.

For the last characteristic map use $[0,1]\times D^{d-1}$, mapping
$D^{d-1}$ to the direction sphere by collapsing its boundary to $s$
and then applying the [radial formula](../index.md). The faces
$t=0$ and $t=1$ map to the divisor and the boundary of the chosen
simplex, while the other boundary points lie on the chosen radius.
All boundaries therefore land in lower-dimensional cells. The finite
union of the closed parameter balls maps onto the Hausdorff space
$B$ by a quotient map, giving the weak topology. $\blacksquare$
