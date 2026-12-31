---
name: An isotopy from a pairing of simplices
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.PL.motion_of_spherical_restrictions
---
## Statement

If $K$ is a locally finite [simplicial complex](../glossary/simplicial-complex.md)
whose vertex links satisfy the [two-sphere conditions](simplicial-three-manifold-links.md),
then there are homeomorphisms $H_t$ of $|K|$ for $0\le t\le1$ with
$H_0$ the identity, $H_t(x)\ne x$ for all $x$ and $t>0$, and both
$H_t(x)$ and $H_t^{-1}(x)$ continuous in $(t,x)$.

## Proof

Such a family is an *isotopy from the identity*. We construct two
isotopies $F_t,G_t$ from the identity which never agree at any point
for $t>0$. The required isotopy will be $G_t^{-1}F_t$.

*Move the points within each simplex.* In the
[barycentric subdivision](../glossary/simplicial-complex.md) a point
has weights $w_s$ on faces $s$ of $K$, supported on a chain. In order
of increasing faces replace each cumulative weight $a$ by
$$
f_t(a)=a-\tfrac{t}{8}\min(a,1-a).
$$
Take successive differences to obtain the new weights. This defines
$F_t$. Each $f_t$ is an increasing homeomorphism of $[0,1]$, so
the support stays the same and the inverse uses $f_t^{-1}$. The map
$(t,a)\mapsto(t,f_t(a))$ is a continuous bijection of the compact
square onto itself, so its inverse too is continuous. The rules
are continuous on each closed simplex and agree on common faces,
since inserting a zero weight merely repeats a cumulative weight.
At positive time the only fixed points are the vertices, since every
cumulative weight strictly between zero and one decreases.

*Pair the vertices of the subdivision.* Use a
[pairing of all faces](simplicial-three-manifold-matching.md).
For each pair $p\subset q$ with $|q|=|p|+1$ put
$$
A=w_p+w_q,\qquad c=\tfrac34,\qquad W_{pq}=\{A\ge c\}.
$$
The sets $W_{pq}$ are disjoint, since two disjoint pairs cannot both
carry this much weight. We construct $G_t$ in each of them, fixing
$A=c$, and use the identity elsewhere.

*The directions at an end of the edge.* Write $C(>p)$ for the
nonnegative weights $z=(w_s)$ supported on a chain of faces properly
containing $p$, allowing any total mass, including zero. Write $|z|$
for the mass of $z$.
We need a homeomorphism
$$
C(>p)\longrightarrow \mathbb R\times C(>q),\qquad z\longmapsto(r,U)
$$
with $|z|=|r|+|U|$ and $w_q=\max(r,0)$. When $w_q>0$ it simply reads
off $w_q$ and the remaining weights. We also need the reversed version
$C(<q)\to\mathbb R\times C(<p)$, with signed coordinate $l$ at $p$
and remaining weights $L$.

Here is the construction on mass one. The chains above $p$ form
the subdivision of the link of $p$, by removing $p$ from each face.
Those below $q$, in reverse order, form the subdivision of the
boundary of the simplex $q$, by taking complements in $q$.
In both descriptions the distinguished vertex is the singleton
$q\setminus p$.

In each of these complexes before subdivision, deleting that vertex
leaves a cone on its link by a homeomorphism fixing the link.
For a simplex boundary the deletion is the opposite face, a cone from
its barycentre on its boundary. For a vertex
link this is the [disc construction for a two-sphere](simplicial-spherical-surface.md).
An edge link is the polygon obtained as a vertex link in that
two-sphere. Its deletion is a path, a cone on the two ends.
A triangle link consists of two points, so deletion leaves a point.

This cone description persists after subdivision. In the original
coordinates, deletion of the subdivided vertex corresponding to
$\{v\}$ keeps precisely the points where $v$ is not the unique
maximum. This follows from the formula for
[subdivision weights](../glossary/simplicial-complex.md).
Thus the old deletion acquires a collar along the link. Over a link
point $y$ it consists of the segment
$$
x=(1-a)y+a v,\qquad 0\le a\le
\frac{\max_i y_i}{1+\max_i y_i}.
$$
For any retained point with $x_v=a>0$, normalising the other weights
gives a unique point $y$ of the old link. We have
$a\le(1-a)\max_i y_i$. At equality $v$ ties for the maximum,
so the least face of the supporting chain contains $v$ and at least
one other vertex. This describes exactly the new link. Run each old
cone radius in the first half of the unit interval and the displayed
segment in the second half. Its endpoint depends continuously on $y$,
so the resulting continuous bijection from a compact cone to the new
deletion is a homeomorphism. With empty link the deletion stays a point.

The mass-one section of $C(>p)$ is therefore two cones glued along
the section of $C(>q)$, one the closed star of $q$ and the other its
deletion. Identify them with $|r|+|U|=1$, using $r\ge0$ for the star
and $r\le0$ for the deletion. At fraction $s$ of a radius from either
apex towards the common base point $b$ take
$(r,U)=(\pm(1-s),s b)$, using straight radii and the plus sign on
the star. With empty base send the two points to $(\pm1,0)$.
Extend by scaling, with zero going to zero. Preservation of total
mass gives continuity in both directions at zero. The construction
for $C(<q)$ is the same with the order reversed.

*Slide along the edge.* On $W_{pq}$ the weights split into those
strictly above $p$ and those strictly below $q$, since $p$ or $q$
occurs and there is no face strictly between them. Use the two
coordinates just constructed. Put
$$
B=1-|L|-|U|=|l|+|r|,\qquad u=r-2\min(l,0).
$$
This unfolds the two signed coordinates into one interval. In fact
$$
l=B-|u|,\qquad r=B-|B-u|,\qquad
A=\min(B,B+u,2B-u).
$$
Thus for fixed $L,U$ with $B\ge c$, the coordinate $u$ runs from
$c-B$ to $2B-c$. Every such value works. The inverse splittings
produce two chains which fit together, since if $w_p>0$ the lower
chain ends at $p$, and otherwise $w_q>0$ and the upper chain starts
at $q$. These formulas give continuous coordinates and inverse.

Keep $L,U$ fixed and send
$$
u\longmapsto u+\tfrac{t}{2}(A-c).
$$
This is an increasing piecewise affine bijection of the interval,
with slopes at least $1/2$ and fixed endpoints. It gives $G_t$ on
the region. Each face has finitely many subfaces and cofaces, so
$W_{pq}$ is closed in a finite subcomplex. The continuous bijection
$(t,x)\mapsto(t,G_t(x))$ of $[0,1]\times W_{pq}$ onto itself has
continuous inverse by compactness.

The subdivision is locally finite too. Each closed simplex meets only
finitely many regions, since a pair meeting it uses at least one
vertex of the simplex. Paste these restrictions together with the
identity on the closed set where $w_p+w_q\le c$ for every pair.
They agree at equality, as do the inverses. The closed simplices
form a locally finite cover since the open stars meet only finitely
many simplices. Pasting on this cover times $[0,1]$ gives joint
continuity for both isotopies and their inverses.

*Exclude coincidences.* Take $t>0$. Where $G_t$ is defined to be
the identity, the point cannot be a vertex. Else $A>c$ and $G_t$
strictly increases $u$. Suppose that $F_t$ gives the same image.
It preserves support, so the same members of the pair have positive
weight before and after the slide.

If $w_p>0$, the weights below $p$ are exactly $L$ at both points.
Their sum is an unchanged cumulative weight less than one, hence zero.
If $w_q>0$, the weights above $q$ are exactly $U$ at both points.
The cumulative weight through $q$ is unchanged and positive, hence one.

If only $p$ occurs, then $u=w_p-B$ and $F_t$ cannot increase $w_p$,
since it is the first weight. If only $q$ occurs, then $u=2B-w_q$
and $F_t$ cannot decrease $w_q$, since it is the last weight. In
either case $B$ is unchanged, a contradiction. If both occur then
$A=B=1$ and $u=w_q$. Now $G_t$ advances $u$ by $t/8$, whereas
$F_t$ advances it by at most $t/16$. This rules out every coincidence.
$\blacksquare$
