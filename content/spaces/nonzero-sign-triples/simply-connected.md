---
value: true
status: lean
lean: TopologyByExample.SignTriples.simplyConnected
---
Delete $(0,0,-)$ to obtain the open set $U_+$, and delete $(0,0,+)$
to obtain $U_-$. The two sets cover the space.

To contract $U_+$, first erase the third coordinate wherever it is $-$.
Next set the third coordinate everywhere to $+$. Finally erase the
first two coordinates. None of these operations produces the zero
triple. The successive maps, starting with the identity, are
order-preserving, hence continuous, and consecutive maps are pointwise
comparable in a fixed direction. If $f\le g$ pointwise, the homotopy
equal to $f$ at time $0$ and $g$ at every positive time is continuous
because opens are upper sets. Thus $U_+$ contracts to $(0,0,+)$.
Reversing the signs gives a contraction of $U_-$.

Every point of $U_+\cap U_-$ lies above one of the four points
supported on just the first or just the second coordinate.
Each point of the first kind and each of the second have a common
upper bound in the intersection. Comparable points are joined by paths
by the same jump construction, so the intersection is path connected.
The two open sets therefore have simply connected union by the
Seifert–van Kampen theorem. $\blacksquare$
