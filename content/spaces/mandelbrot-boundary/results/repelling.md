---
name: 'Generically every cycle repels'
status: lean
lean: TopologyByExample.MandelbrotBoundary.residual_repelling
order: 38
---
## Statement

For a residual set of $c\in B$, whenever $p>0$ and $f_c^p(z)=z$ in
the complex plane we have $|(f_c^p)'(z)|>1$.

## Proof

Fix $p$. The pairs $(c,z)$ satisfying the return equation with
$|(f_c^p)'(z)|\le1$ form a closed set. Over a compact parameter set
the second coordinates lie in a common closed disc, since periodic
points have bounded orbit and $K_c$ lies in the disc of radius
$\max(2,|c|)$. The [projection is closed](../../../theorems/closed-projection-compact-bounds.md).

Its complement is dense in $B$ by [fixed landing](fixed-landing.md).
At each nonzero parameter with critical orbit ending at a fixed point,
all cycles repel by expansion for strictly preperiodic critical orbits.
Intersect the resulting relatively open dense sets over $p\ge1$. $\blacksquare$
