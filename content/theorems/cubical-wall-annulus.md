---
name: An odd cubical wall in a topological image of a shell
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Rim.odd_annulus
---
## Statement

Let $J$ be a homeomorphism of $\mathbb R^3$ and let $O$ be an
open set containing
$$
J\bigl(\{z:1\le\|z\|_\infty\le5\}\bigr).
$$
Suppose $a\notin O$ has all coordinates irrational and
$\|J^{-1}(a)\|_\infty<3$. Then $O$ contains a
[cubical wall of Euler characteristic two](cubical-wall-cuts.md)
meeting the ray $\{(a_1,a_2,t):t\ge a_3\}$ an odd number of times.

## Proof

Use the maximum norm. Put
$$
W=J(B(0,3)),\qquad V=J\bigl(\{z:2<\|z\|<4\}\bigr).
$$
Then $W$ has compact closure, contains $a$, and has frontier
contained in $V$. Choose $\delta>0$ so that the open
$2\delta$-neighbourhood of the image of the closed shell lies
in $O$, and the open $4\delta$-neighbourhood of $\partial W$
lies in $V$.

Take $h=1/n<1$ small enough that points within distance $h$ on
the closed ball of radius five have images less than $\delta$
apart, by uniform continuity. Use as samples the points $z_i$
of $h\mathbb Z^3$ in the closed shell of radii one and five.
Join them according to the [cubical shell graph](cubical-shell-graph.md)
of integer radii $n,5n$, scaled by $h$. Every cocycle has a
potential on this graph.

About each $J(z_i)$ take a closed rational coordinate box $P_i$
containing the open ball of radius $\delta$ and contained in
the open ball of radius $2\delta$. On each axis choose all
lower and upper levels distinct, by avoiding finitely many
levels at each choice. The boxes lie in $O$ and adjacent boxes
meet, since adjacent samples are at most $h$ apart.

Set
$$
D_i=\{J(z):2<\|z\|<4,\ \|z-z_i\|<h\}.
$$
These open sets lie in the interiors of the respective boxes.
They cover $V$ by rounding coordinates to the grid. If two
samples are each less than $h$ from a common such $z$, they
are less than $2h$ apart and hence at most $h$ apart. They
also lie in one slab, since some coordinate of $z$ has absolute
value greater than two and $h<1$. Thus intersecting $D_i$
correspond to adjacent samples.

Finally every box meeting $\partial W$ lies in $V$ by its
diameter bound. It is therefore covered by the $D_j$, and its
own $D_i$ contains $J(z_i)$. The [finite cover of the frontier](cubical-wall-collar.md)
now gives the required wall. $\blacksquare$
