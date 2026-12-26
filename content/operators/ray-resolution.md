---
name: Ray space of the specialisation order
arity: 1
lean: TopologyByExample.RaySpace {arg1}
notation: 'R({arg1})'
phrase: the ray space of {arg1}
---
## Definition

For points of $X$, write $p<q$ if $p\in\overline{\{q\}}$ and
$q\notin\overline{\{p\}}$. Adjoining equality to this strict
specialisation relation gives a partial order. Distinct points with
the same neighbourhoods are incomparable.

The **ray space** $R(X)$ has underlying set $X\times(0,\infty)$.
Call $p$ the *label* and $t$ the *height* of $(p,t)$. At each
$(p,t)$ take as basic neighbourhoods the sets
$$
 B(p,V,d)=\bigl(\{p\}\times V\bigr)
 \cup\bigcup_{q>p}\bigl(\{q\}\times(0,d)\bigr),
$$
where $V$ is an open interval in $(0,\infty)$ containing $t$ and
$d>0$. The same $d$ works for every higher ray.

Two such neighbourhoods at $(p,t)$ have a common refinement by
intersecting the intervals and taking the smaller bound. At a point
on a higher ray in $B(p,V,d)$ use the interval $(0,d)$ and bound
$d$ again. Transitivity then keeps this neighbourhood in $B(p,V,d)$.
Thus these sets form a basis.

## Notes

Each ray has the usual real topology. A sequence of heights tending
to zero on one ray converges to every point on every lower ray.
The resulting space is [$T_1$](../theorems/ray-space-t1.md) and
[locally contractible](../theorems/ray-space-local-bases.md).
For an Alexandrov $T_0$ space $X$, the projection onto $X$
[lifts maps from metrizable spaces with prescribed values on a closed
set](../theorems/ray-space-lifting.md). It preserves the
[homotopy groups](../theorems/ray-space-homotopy.md) and
[singular homology](../theorems/ray-space-homology.md).
