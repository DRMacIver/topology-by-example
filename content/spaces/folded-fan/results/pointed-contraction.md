---
name: A contraction of the folded fan fixing the vertex
status: lean
lean: TopologyByExample.PlanarLipschitz.folded_pointed
---
## Statement

The vertex $o$ is a strong deformation retract of the folded fan.

## Proof

Linearly shrinking every height towards zero would separate the
two representatives of a folded point. First collapse the folds.
Define a continuous height map $h:[0,4]\to[0,4]$ by
$$
h(t)=
\begin{cases}
2t & 0\le t\le 1/2,\\
1 & 1/2\le t\le 3/2,\\
2t-2 & 3/2\le t\le 5/2,\\
3 & 5/2\le t\le 4.
\end{cases}
$$
Keep the address fixed throughout. In the first half of the
homotopy interpolate linearly from $t$ to $h(t)$.
For every fold of centre $a$ and radius $r$, the whole interval
$[a-r,a+r]$ lies in one of the two constant pieces of $h$, with
value $a$. Heights $a-u,a+u$ in this interval therefore remain
symmetric about $a$ and stay in the interval. They give the same
point throughout.

In the second half interpolate from $h(t)$ to zero. Identified
heights now move together, and height zero stays fixed in both
halves. This continuous motion descends to a homotopy on the fan
because $\mathrm{id}_{[0,1]}\times q$ is a continuous surjection
from a compact space to a Hausdorff space, hence a quotient map.
$\blacksquare$
