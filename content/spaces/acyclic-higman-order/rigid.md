---
value: true
status: lean
lean: TopologyByExample.RigidHigman.rigid
---
A point $y$ is above $x$ exactly when every open set containing $x$
contains $y$. Thus homeomorphisms are automorphisms of the order.

A *walk* of length three from $x$ is a sequence $(x,y_1,y_2,y_3)$ in
which any two consecutive points are comparable. Consecutive points may be equal.
An automorphism $f$ carries the walks from $x$ bijectively to the
walks from $f(x)$, so the two points have equally many. Let $w_0(x)=1$
and let $w_{k+1}(x)$ be the sum of $w_k(y)$ over all $y$ comparable to $x$,
including $x$ itself. Then $w_3(x)$ is the number of walks of length three
from $x$. Applying this rule to the
[table of immediate predecessors](../higman-order-complex/index.md)
gives the following values, listed in order within each range.

| Points | Numbers of walks |
| --- | --- |
| 0–11 | 2477, 2919, 2978, 3011, 3023, 2992, 3261, 4614, 3797, 3926, 4137, 3709 |
| 12–23 | 3774, 3723, 4523, 4542, 5088, 4133, 6875, 6949, 7714, 8140, 8177, 8782 |
| 24–35 | 8568, 1925, 1729, 1837, 2017, 1855, 1854, 1774, 1777, 1823, 1748, 1904 |
| 36–47 | 1984, 1982, 2148, 2336, 2009, 2488, 2469, 2522, 2672, 2534, 2632, 3388 |
| 48–59 | 3278, 3628, 3686, 4676, 5167, 4489, 5369, 4569, 4658, 5135, 6437, 6480 |
| 60–71 | 6831, 5896, 2521, 3509, 3609, 3742, 4284, 4802, 5630, 5780, 5967, 6473 |
| 72–83 | 8030, 6504, 10287, 9085, 10029, 8401, 6479, 6520, 9347, 11896, 16841, 16850 |

These 84 numbers are pairwise distinct. Every automorphism of the order is
therefore the identity. $\blacksquare$
