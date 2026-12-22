---
name: Finite homotopy models relative to a finite set
kind: general
concerns: {properties: [artinian, t0, finite, ultraconnected]}
status: lean
lean: TopologyByExample.ArtinianSpace.finite_deformation
---
## Statement

Let $D$ be a finite subset of an [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md) $X$. There is a finite subspace
$S\supseteq D$ and a retraction $r:X\to S$ such that the retraction and inclusion
are homotopy inverses.
More precisely, writing $i:S\hookrightarrow X$ for inclusion,
$i\circ r$ is homotopic to the identity relative to $D$. The preimages
of principal opens under $r$ are [ultraconnected](../properties/ultraconnected.md).

## Proof

Write $x\le y$ if $y\in\overline{\{x\}}$, so the principal opens are
the sets $\mathord\downarrow x$. As in the construction of a
[finite retract for compact tests](artinian-finite-test-retract.md),
use a finite family $F$ of nonempty ultraconnected opens with a least
member $p_F(x)$ containing each $x$. We may
[enlarge any finite family](artinian-directed-family.md) of such
opens to one with this property. Start with the principal opens
at the points of $D$.

An order preserving section $s$ of $p_F$ gives a retraction
$R=s\circ p_F$ onto its image. We can require $s(U)$ to dominate
all points of any prescribed finite set that lie in $U$. Always
include $D$ in that set. Then $R$ fixes $D$, since at $x\in D$
we have $x\le R(x)\in\mathord\downarrow x$. Also $R$ takes each
member of $F$ into itself.

Construct increasing families $F_n$ and associated retractions
$R_n$. After choosing $R_n$, refine the family by adjoining finite
decompositions of the open sets $X\setminus\overline{\{y\}}$ for
each $y$ in the image of $R_n$ and, when $n>0$, in the image of
the map $T_{n-1}$ below. Such decompositions into nonempty
ultraconnected opens follow by applying the
[finite cover theorem](artinian-ultraconnected-cover.md) to the
[Artinian subspaces](subspace-artinian.md). Enlarge again to
obtain $F_{n+1}$ and choose $R_{n+1}$. Finally take a second
retraction $T_n$ for $F_n$ whose section dominates the points
of both finite images of $R_n$ and $R_{n+1}$ in each member.
Since both maps preserve each member of $F_n$,
$$
R_n(x)\le T_n(x),\qquad R_{n+1}(x)\le T_n(x).
$$

For each $x$, the decreasing sequence $p_{F_n}(x)$ eventually
stabilises. From then on $R_n(x)\le x$ and $T_n(x)\le x$.
Indeed both values lie in the stable neighbourhood. If one of
them, say $y$, fails to satisfy $y\le x$, a subsequent refinement
will contain a neighbourhood of $x$ missing $y$, a contradiction.

Use the identity at time zero, $T_n$ at time $1/(n+1)$ and
$R_{n+1}$ on the interval $(1/(n+2),1/(n+1))$. At each positive
time the nearby maps lie pointwise below the map at that time,
giving continuity since opens are lower sets. At $(0,x)$ every
sufficiently early map takes $\mathord\downarrow x$ into itself
by monotonicity and the preceding paragraph. This proves joint
continuity there too. The homotopy fixes $D$ throughout and ends
at $T_0$. Take $S$ to be its image at time one. The preimages
of principal opens are the members of $F_0$. $\blacksquare$
