---
value: false
status: lean
lean: TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
---
We show that $\infty$ has no compact neighbourhood. Suppose that $K$ is one. It
contains a tail $T_n$, and so the set $D = \{(x, 0) : n < x < n + 1\}$. As for the
set in the proof that the space does not have
[countable extent](countable-extent.md), $D$ is closed (a point $(z, 0)$ outside
it has the neighbourhood $W_z$, the point $\infty$ has the neighbourhood
$T_{n+1}$, and the other points are isolated) and discrete. So $D$ is a closed
subset of the compact set $K$, hence compact, and discrete, hence finite, since
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md).
But $D$ is infinite. $\blacksquare$
