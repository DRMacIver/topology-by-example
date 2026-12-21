---
value: true
status: lean
lean: TopologyByExample.DoubleRay.weak
---
We show that a continuous map $f:Y\to X$ is nullhomotopic whenever
all the base points in its image have coordinates strictly below
some $a\in L$. Choose a [path](../long-ray/path-connected.md) $u$
from $a$ to the least point $0$ of $L$.

At time $t$ replace every coordinate $x<a$ in the image by
$\min(x,u(t))$, keeping the copy of the ray unchanged. Send all
remaining points on each side to a chosen pole on that side. This
defines a continuous map on $[0,1]\times Y$. For coordinates below
$a$ use continuity of the minimum in the order topology and lift
open intervals to bands or to the given wing. For points sent to
a pole, its cap is a neighbourhood containing the images of that
entire cap at all times.

At time zero each original image point specialises to its new
value. At time one compare the map with the continuous map sending
the base to $b(0)$ and each cap to $w_i(0)$ on its side. The latter
values specialise to the time-one values and also to $b(0)$. Each
such pointwise comparison gives a homotopy. Indeed, if every
neighbourhood of one map value contains the other, use the former
map at time zero and the latter at every positive time. Thus $f$
is nullhomotopic.

The space is nonempty. The image of a sphere is compact and meets
the closed base in a compact subset, which is bounded in the long
ray. The argument therefore applies to every sphere map. $\blacksquare$
