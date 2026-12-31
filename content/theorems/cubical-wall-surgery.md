---
name: Removing intersections of two transverse cubical walls
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Sphere.clear
---
## Statement

In a metric space $X$ with local isometric coordinates
$\pi\colon X\to\mathbb R^3$ as in the
[cutting theorem](cubical-wall-cuts.md), let $S,T$ be transverse
cubical walls of Euler characteristic two. Let $O$ be open with
$T\subseteq O$, and $K\subseteq S\setminus O$ closed and connected,
possibly empty. There is a cubical wall $Q$ of Euler characteristic
two with
$$
K\subseteq Q\subseteq S\cup O,\qquad Q\cap T=\varnothing.
$$

## Proof

*Choosing a cap.* Suppose $S$ meets $T$. By the
[innermost cut](cubical-wall-cuts.md) on $T$ there is an
intersection component $C$ cutting off a closed half $D$ of $T$
with $D\cap S=C$. Cut $S$ along $C$ too. Since $K$ is connected
and misses $C$, one of the closed halves $A$ contains $K$.
Select the sides of $T$ and $S$ so that locally along $C$, $A$
is on the selected side of $T$ and $D$ on that of $S$. Either
choice of side is available by reversing the preferred signs and
complementing the octant selection.

The union $A\cup D$ is compact and connected. Its Euler count is
$1+1-0=2$ by the counts for the halves and $C$ in the cutting
argument. At $C$ it is locally the wall of the intersection of
the two closed selected sides. Indeed their defining inequalities
use disjoint axes. Away from $C$ it inherits the old local models.
We separate the levels used by the two walls and push $D$ off $T$
in one operation.

*Moving the cap.* In coordinate $i$ choose a Lipschitz function
$w_i\colon X\to[-1,1]$ with the following values on neighbourhoods
of the indicated sets.

* Use zero on $K$ and where $i$ is active for $S$.
* Where $i$ is active for $T$, use the preferred sign of that
  coordinate, regarded as $1$ or $-1$.

The three prescribed sets are disjoint compact sets. Indeed an
active axis can only disappear locally, with its level unchanged
while it remains active. The functions can therefore be made
with disjoint cutoffs for the two nonzero values, each equal to
one near the corresponding set and decreasing linearly in the
distance to it until zero. Omit empty sets.

For small positive rational $t$, on a neighbourhood of $S\cup T$
define $u_t(x)$ by taking the nearby lift of $\pi(x)+tw(x)$.
This is an open embedding there. In detail, cover a compact
neighbourhood by finitely many smaller coordinate balls with
room to lift the displacement in larger balls. For sufficiently
small $t$ the nearby lifts agree by local injectivity. In each
chart the added term has Lipschitz constant less than one.
Thus the map is injective there and open, since for a target near
the image of a point, subtracting the perturbation from that
target gives a contraction of a small closed ball about the point
into itself. Equal images would have preimages at distance at
most $2t$, which puts them in a common chart by compactness.

The image of each local model retains the same octants, since
each active coordinate changes by a constant near its centre.
Thus $u_t(A\cup D)$ has the same Euler count. For sufficiently
small $t$ the shifted levels of $T$ are distinct on each axis
and miss all the levels of $S$, by finiteness. This gives
compatible preferred signs. Injectivity of the coordinates on
each old active locus persists. Otherwise, along $t\to0$ a pair
of distinct points on that compact locus with equal new
coordinates would have limits with equal old coordinates. The
limits must coincide, so eventually the two images would lie
in one coordinate ball, contradicting injectivity. The separation
of levels now gives the required injectivity on the combined wall.

*Counting the remaining intersections.* Near $S$ the motion
preserves its local model and both sides, since active coordinates
are unchanged. Near $T$ it moves the closed selected side strictly
into its interior, since every zero active coordinate difference
becomes preferred and every preferred sign persists. These
statements hold uniformly near the respective walls for small
$t$ by compactness. Thus $u_t(A)\subseteq S$, $u_t(D)$ misses
$T$ and $u_t(A)$ misses $C$. For the last assertion use the side
condition along $C$ and compactness away from $C$. Also $K$ stays
fixed and $u_t(D)\subseteq O$.

At any remaining contact with $T$ the new wall agrees locally
with $S$, since the preimage lies in $A\setminus C$. The new
intersection is therefore relatively open and closed in the
old intersection, is still transverse and omits $C$. Repetition
terminates because the original intersection has only finitely
many components. $\blacksquare$
