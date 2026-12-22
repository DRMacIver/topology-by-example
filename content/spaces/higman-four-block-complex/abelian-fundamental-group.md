---
value: false
status: lean
lean: TopologyByExample.HigmanAsphericalRealization.nonabelian
---
In [block $b$](index.md) take the induced subcomplex $U$ on $L_b$ and
levels $0,1,3,4$ and the induced subcomplex $V$ on levels $1,2,3$.
Together they cover the block since no point of level two is comparable
to a point of $L_b$ or of either end level. Lower levels $1,3$ of $U$
onto $0,4$ respectively, then project the latter to $L_b$ by $f_0,f_4$.
These order maps decrease each point, giving a homotopy retraction to
$L_b$. Likewise $V$ retracts to level two. Their intersection is the
disjoint union of the circles at levels one and three.

The order complex of $L_b$ retracts onto the edge loop
$S_b=(v,z_1,z_2,z_3,v)$. The order map sending $z_0,z_4$ to $v$
and fixing the other points collapses the two triangles onto their
edges in this circle. The maps from the two intersection circles to
level two have degree one. By the table their maps to $S_b$ have
degrees one and two. Van Kampen gives the group
$\langle a,t\mid tat^{-1}=a^2\rangle$. The base generator $a$ goes round
$S_b$ and $t$ goes round $S_{b+1}$, oriented to conjugate $a$ to $a^2$.
Both have infinite order, as seen by making $a$ translate the real line by
one and $t$ double it.

Group the blocks into pairs $0,1$ and $2,3$. In each pair the intersection
retracts to a circle representing the stable letter of the first block and the base generator
of the second. Thus the group of the pair is an amalgam over an infinite
cyclic subgroup. The two pairs meet in $L_0\vee L_2$. In either amalgam
the two outer generators freely generate by normal form. Indeed the
affine action above shows that neither outer cyclic subgroup intersects
the amalgamating subgroup nontrivially. A further amalgamation along this
free group gives
$$
\langle x_i\ (i\in\mathbb Z/4)\mid
x_{i+1}x_i x_{i+1}^{-1}=x_i^2\rangle,
$$
where $x_i$ goes round $S_i$. The first block group embeds and is
nonabelian. $\blacksquare$
