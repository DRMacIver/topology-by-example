---
property: countable-dense-homogeneous
value: false
status: lean
lean: TopologyByExample.BernsteinCross.not_cdh
lean_proof: 'TopologyByExample.BernsteinCross.not_cdh A h_small'
when: [two, small]
---
Take a [countable dense set](separable.md) $D$ and distinct indices
$i,j$. At the $i$th coordinate of each $d\in D$ choose a countable
neighbourhood base. Enumerate all these neighbourhoods with their
labels $d$ and choose a fresh point in each, possible since no point
of $G_i$ is isolated. Replace $d_i$ by the chosen point each time,
leaving the other coordinates of $d$ unchanged.

The resulting countable set $E$ projects injectively at $i$.
It is dense since an open set containing $d$ contains all sufficiently
small changes of $d_i$. Enlarge $E$ by two points differing only at $j$.
No homeomorphism can send this enlarged set onto $E$, since it must
[preserve agreement](../results/coordinates.md) at $i$. $\blacksquare$
