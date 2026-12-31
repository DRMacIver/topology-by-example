---
name: Reducing the fixed point problem in a cylinder to finitely many affine germs
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.Sweep.sweep_of_two
---
## Statement

Let $m\ge2$. Give $E=\mathbb R^m\times\mathbb R$ the maximum norm
and write $D=[-1,1]^m\times[0,1]$. Suppose $H$ is a compactly
supported homeomorphism of $E$ satisfying two conditions.

* Whenever $(x,r)$ and $H(x,r)=(y,s)$ both lie in $D$,
  $\max(\|x\|,\|y\|,r,s)<1/100$.
* There is a $\delta>0$ such that $H(x,0)=(y,0)$ and
  $\|x\|\le1$ imply $\|x-y\|>\delta$.

For every $\varepsilon>0$ there are homeomorphisms $K,L$ of $E$
such that $K$ fixes the complement of $D$, $L$ fixes all points
of norm at least two and moves every point by less than
$\varepsilon$, and $LHK^{-1}$ has only finitely many fixed points
in $D$, with an affine formula near each.

## Proof

We shall arrange that at any agreement $K(z)=G(z)$ in $D$,
where $G$ is a small perturbation of $H$, the map $G$ is affine
near $z$ and $K^{-1}$ has finitely many local affine formulas
near $K(z)$. A [final translation](cylinder-affine-shift.md)
will then suffice.

*The two grids.* Choose $0<d<1/1000$ with $5d<\delta$.
By [compactness](../properties/compact.md), for some $a>0$
every sufficiently small uniform perturbation $G$ of $H$ still
satisfies the first condition, and for returns to $D$ with
$r,s\le a$ one has $\|x-y\|>5d$. Indeed a sequence violating
either assertion for perturbations tending to $H$ and heights
in the second assertion tending to zero would give a violation
of an original condition in the limit.

Tile $C=[-1/4,1/4]^m$ by a finite rectangular grid $Q$ of mesh
less than $d$, including all faces. For a second tiling $P$
allow subdivision of lower dimensional faces while retaining
the higher dimensional ones. Use the family of rectangular
tilings in which the relative interiors partition $C$ and any
closed face meeting a relative interior contains its closure,
with every face of diameter less than $d$. This family is
refinable. Cut all faces of dimension at most $k$ with the same
fine coordinate cuts, including all old endpoint coordinates,
and retain the higher faces. The interior and containment
conditions persist by the choice of cuts.

[Prepare the two grids](cylinder-contact-grids.md), perturbing
$H$ by a postcomposition of size less than $\varepsilon/2$
supported in the open ball of radius two, small enough to
retain the preceding bounds. Denote the resulting map by $G$.
At a contact $G(x,0)=(y,0)$ from a $p$-face $A$ to a $q$-face
$B$ we have $p+q\ge m+1$. Call a pair *forbidden* if it has a
contact, $p+q=m+1$ and $2\le p<m$. Each such $A$ has at most
one forbidden partner. The other equality contacts have affine
neighbourhoods.

*Compression towards the dual faces.* For either tiling let
$A^*$ be the union of the convex hulls of centres along all
strictly increasing chains of faces starting with $A$. Its
dimension is at most $m-\dim A$. Form the compact relation
$$
R=\bigcup_A A\times A^*.
$$
For $0<t<1$ each point of $C$ has a unique representation
$tx+(1-t)z$ with $(x,z)\in R$.

Here is the verification. Discard trailing centres with zero
coefficient. The mixture lies in the relative interior of the
last face $B$, since its centre has positive weight. This face
is thus determined by the mixture. Within $B$ take radial
coordinates from its centre $c$, with radius one at the relative
boundary. For radius $\rho\le t$ the answer is $z=c$, with $x$
obtained by dividing the radial vector by $t$. This includes
a singleton face. Otherwise, write the point as $c+\rho(b-c)$,
where $b$ is on the relative boundary. Represent $b$ in its
smaller face by the pair $(x,z')$ at weight $t/\rho$. Set
$$
z=c+\frac{\rho-t}{1-t}(z'-c).
$$
Appending $B$ to the chain gives the required pair. Conversely
if $z\ne c$, removing the final centre term leaves both $x$
and the renormalised $z'$ in a single proper face of $B$.
Their mixture lies on the relative boundary, so the radius
forces exactly these coefficients. Induction gives uniqueness.

Let $C_{P,t}$ send $(1-t)x+tz$ to $tx+(1-t)z$ for the source
tiling, and define $C_{Q,t}$ similarly. These are homeomorphisms
by compactness and uniqueness, with inverse obtained by replacing
$t$ by $1-t$. They vary continuously in $t$ by the same argument
on closed subintervals of $(0,1)$. At fixed $t$ each uses
finitely many affine formulas. On each product of a face and
a chain simplex the input projection is affine and injective,
so its inverse on that product extends affinely. Both points
of a pair lie in a single face, so the motion is less than
$d$. The boundary is preserved, since a boundary mixture must
have both terms on the same supporting hyperplane.

Extend across the collar between $C$ and $2C$ by rescaling the
boundary map, interpolating the weight linearly to $1/2$ at
the outer boundary. This gives global homeomorphisms, equal to
the identity off $2C$ and moving points by less than $2d$.

*Moving the dual faces.* We need a continuous family $\psi_s$
of homeomorphisms of $\mathbb R^m$, constant for $s$ near and
beyond either end of $[0,1]$ and equal to the identity off
$2C$. Require the joint map $(x,s)\mapsto(\psi_s(x),s)$ to
be a homeomorphism given by finitely many affine formulas.
The initial map must move every point by less than $d$ and
the final map must move points of norm at most $1/50$ by more
than $1/32$. Start with a translation increasing from zero to
a vector of norm $1/16$. Multiply the vector by the minimum
of a piecewise linear time factor increasing from zero to one
and a radial cutoff equal to one on $C$ and zero off $2C$.
The spatial perturbation is Lipschitz with constant at most
$1/4$, so the maps are homeomorphisms.

For a $q$-face $B$ of the original rectangular grid $Q$, the
dual lies in the rectangle $T_B$ cut out in $C$ by fixing the
$q$ varying coordinates of $B$ at their midpoints. Indeed,
those intervals persist in every larger face of $Q$. An event
for $A,B$ is a point $(y,s)$ with $y\in\psi_s(A^*)\cap T_B$.
We can make all events for $p+q\ge m+1$ finite in number and
exclude all those for $p+q>m+1$.

To see this, the swept image of $A^*\times\mathbb R$ lies in
finitely many affine flats of dimension at most $m-p+1\le q$.
Project onto the $q$ specified spatial coordinates. Where the
projection has rank less than $q$, a generic small translation
makes the projected flat miss the specified point. In the
remaining case each flat contributes at most one point by
injectivity. In the constant end regions use the spatial flats
alone, of dimension at most $m-p<q$, to exclude all events.
Make the translation by a small postcomposition equal to a
translation throughout a neighbourhood of $C$ and tapered
to zero before leaving $2C$. Its inverse on $C$ is the inverse
translation, so the count applies. The strict bounds at the
ends persist for sufficiently small changes.

We may also give distinct event points distinct times. Relabel
$s$ by $s+\ell(y)$, where $\ell$ is a generic small linear
functional clipped to a small interval, agreeing with the
linear functional on $C$. The new time increases strictly for
each fixed input $x$, since $s\mapsto\psi_s(x)$ is uniformly
Lipschitz. In fact any continuous choice among finitely many
affine formulas is Lipschitz, by subdividing a segment at the
finitely many crossings of distinct restrictions. Relabelling
is a shear on the output and a strictly increasing change along
each time line on the input. The latter is a homeomorphism by
the uniform lower bound on its increments. Inverting a
homeomorphism given by finitely many affine formulas again
requires only finitely many such formulas. The images of the
singular formulas have empty interior, and the inverse formulas
from the others suffice everywhere by density and continuity.
Thus relabelling preserves the required form and leaves shorter
constant intervals at the ends.

Now eliminate events for forbidden pairs in decreasing order
of $p$, restoring the preceding position and time conditions
before each pair. Absence of earlier events persists under
small changes by compactness, using the constant ends. At an
event time for $A,B$, the whole rectangle $T_B$ misses the
moving duals of larger source faces by the strict dimension
inequality. It also misses those of other $p$-faces. Otherwise
the events would be at the same point by separation of times,
and the inverse image of that point would be in the duals
of two different $p$-faces. Such a point belongs to a dual
of a larger face. Indeed the positive centre coefficients in
a chain are determined by successively projecting radially to
the boundary of the face containing the point in its relative
interior. The first centre with positive coefficient must
therefore belong to a face containing both source faces.

Choose a small neighbourhood of this rectangle at this time
avoiding all the indicated moving duals and the end intervals.
As $q<m$, the rectangle has a free coordinate. Squeeze it in
that coordinate into itself, missing the event point at the
given time. Explicitly, choose the sign of the coordinate
so the point has nonnegative coordinate. Subtract a small
positive multiple of a piecewise linear bump equal to one on
the nonnegative half of the rectangle at that time and zero
outside the neighbourhood and near the negative end. Such a
bump is obtained by cutting off the maximum-norm distance to
that half. Use a coefficient small enough for strict increase
along each coordinate line and iterate until the whole rectangle
has negative coordinate at that time.

Postcompose the family by the inverse squeeze. Any event with
this rectangle must have arisen from an old one, and the chosen
one disappears. No earlier forbidden pair reappears. For other
source faces already treated this follows from the support,
and for $A$ itself there is just one forbidden target. Repeat
until this pair has no events. After the last pair restore the
dimension conditions by one more small perturbation.

*Putting the motion in the cylinder.* For a small $t>0$ set
$$
s=\min(r/t-1,3-4r)
$$
at height $r$. When $s\ge0$ use the horizontal homeomorphism
$$
C_{Q,t}^{-1}\,\psi_s\,C_{P,t}.
$$
For $-1\le s\le0$ change both weights linearly from $1/2$ to
$t$ and run an isotopy from the identity to $\psi_0$ obtained
by contracting its support to a point at the initial time.
This is conjugation by dilations of factor $1+s$, with the
identity at $s=-1$. For $s\le-1$ use the identity. Keeping
height unchanged gives the homeomorphism $K$ with the required
support.

An agreement with $G$ inside $D$ has both horizontal norms
and the common height less than $1/100$. It cannot occur for
$s\le0$, since then $r\le t\le a$ and the horizontal motion
is less than $2d+d+2d$. It cannot occur for $s\ge1$, since
the compressed input has norm less than $1/50$ and the two
compressed points are less than $2/100+4d<1/32$ apart.
Thus $0<s<1$ and $r=t(1+s)$.

Choose incidence pairs $(x,z)$ and $(y,w)$ for the two
horizontal coordinates. The agreement equations are
$$
\begin{aligned}
G((1-t)x+tz,t(1+s))&=((1-t)y+tw,t(1+s)),\\
\psi_s(tx+(1-t)z)&=ty+(1-t)w.
\end{aligned}
$$
At $t=0$ the first equation gives a contact, forcing
$p+q\ge m+1$. The second gives an event, forcing
$p+q\le m+1$ and excluding the forbidden pairs. The remaining
possibilities are $(1,m)$ and $(m,1)$, so $G$ is affine near
the input. This conclusion persists for all sufficiently small
positive $t$. Otherwise a sequence of failures would have a
subsequence converging in the two compact incidence relations
and the closed time interval to a solution at zero, where
affineness holds on an open neighbourhood.

Near such an agreement the compression weights are constant,
and the two compressions used in the inverse formula act
inside $C$ by the same norm bounds. Thus $K^{-1}$ uses finitely
many local affine formulas. Apply the
[final translation](cylinder-affine-shift.md) to $GK^{-1}$
with displacement less than $\varepsilon/2$. Combining the
two postcompositions gives $L$. $\blacksquare$
