---
value: true
status: lean
lean: TopologyByExample.DoubleOriginPlane.locallyInjectivelyPathConnectedSpace
---
We show that the basic open neighbourhoods form a base of open
[injectively path connected](../../properties/injectively-path-connected.md) sets.

*Points other than $0$ and $0^*$.* For $z \in \mathbb{R}^2 \setminus \{0\}$, sufficiently small
open Euclidean discs around $z$ lie inside $\mathbb{R}^2 \setminus \{0\}$, where the subspace
topology coincides with the Euclidean topology. Each such disc is convex, so any two distinct
points in it are joined by a straight-line segment, which is an injective continuous path
(an arc).

*The origin $0$.* For each $r > 0$, the basic open neighbourhood
$V_r = \{0\} \cup (B(r) \cap H^+)$ is a convex subset of $\mathbb{R}^2$. Moreover, its
subspace topology in $X$ agrees with its Euclidean subspace topology: points in
$B(r) \cap H^+$ have their Euclidean neighbourhoods, and the basic neighbourhoods $V_s$
($0 < s \le r$) of $0$ are precisely $B(s) \cap V_r$. Hence the straight-line segment in $V_r$
between any two distinct points of $V_r$ is continuous and injective into $V_r$, so $V_r$ is
injectively path connected.

*The origin $0^*$.* The exact same argument applies to the basic open neighbourhoods
$V_r^* = \{0^*\} \cup (B(r) \cap H^-)$ of $0^*$, reflecting across the $x$-axis to exchange
$H^+$ and $H^-$. $\blacksquare$
