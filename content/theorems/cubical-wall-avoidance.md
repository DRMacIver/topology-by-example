---
name: Replacing a cubical wall to avoid a compact set with thin projections
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Sphere.avoid_dust
---
## Statement

Let $S\subseteq\mathbb R^3$ be a
[cubical wall of Euler characteristic two](cubical-wall-cuts.md).
Let $D\subseteq\mathbb R^3$ be compact with all three coordinate
projections [nowhere dense](../properties/baire.md), and $J$ a
homeomorphism of $\mathbb R^3$. Let $O$ be open with
$S\cap J(D)\subseteq O$.

Suppose $K\subseteq S$ is closed and connected, misses $J(D)$
and has at least two distinct first coordinates. There is a
cubical wall $Q$ of Euler characteristic two such that
$$
K\subseteq Q\subseteq S\cup O,\qquad Q\cap J(D)=\varnothing.
$$

## Proof

*An empty shell.* Fix a contact point $J(x)\in S\cap J(D)$.
Choose $p\in K$ whose first coordinate differs from that of
$J(x)$. Take an open neighbourhood $U\subseteq O$ of $J(x)$
missing $K$ and the plane with first coordinate $p_1$.

Use the maximum norm. There are arbitrarily small positive
radii $s$ for which $x_i+s$ and $x_i-s$ both miss the $i$th
projection of $D$, for each $i$. The forbidden radii lie in
six closed nowhere dense sets. No point of $D$ then has
distance $s$ from $x$. By compactness we can choose
$0<r<s<R$ such that
$$
J(\overline B(x,R))\subseteq U,\qquad
D\cap\{z:r\le\|z-x\|_\infty\le R\}=\varnothing.
$$
Put $L=J(B(x,r/2))$ and
$W=U\setminus\bigl(J(D)\cup\overline L\bigr)$.

*Surrounding the inner ball.* Take a homeomorphism $F$ sending
zero to $x$ and the shell of radii $1,5$ to the shell of radii
$r,R$. Use an increasing piecewise linear homeomorphism of the
radius taking $1,5$ to $r,R$, followed by translation by $x$.
Choose $a\in L$ with all coordinates irrational, close enough
to $J(x)$ that $\|(JF)^{-1}(a)\|_\infty<3$. Since $W$ contains
the image under $JF$ of the first shell and misses $a$, it
contains a [wall $T$ with odd ray count](cubical-wall-annulus.md)
for $a$.

We can make $T$ transverse to any current wall containing $K$.
Apply the [small normal motion](cubical-wall-surgery.md) to
$T$ alone, keeping it in $W$ and taking a small positive
rational step that separates all its active levels from those
of the current wall. In coordinate $i$ make the displacement
zero near the plane with coordinate $a_i$. This is possible
since $a_i$ is irrational, and preserves the count, as in the
[descent argument](cubical-wall-double-cover.md).

*Removing contacts.* By [wall surgery](cubical-wall-surgery.md)
replace the current wall by one missing $T$, retaining $K$ and
adding points only in $W$. This new wall misses $L$. Otherwise
its union with $L$ would be connected and would contain both
$a$ and $p$. Adjoin the vertical line through $p$, which misses
$T$ by the choice of $U$, and a horizontal plane above $T$.
This gives a connected set missing $T$ containing $a$ and an
arbitrarily high point on the test ray, contrary to
[separation](cubical-wall-separation.md).

The neighbourhoods $L$ so obtained cover the compact set
$S\cap J(D)$. Use a finite subcover and perform the replacements
successively, starting with $S$. Each operation adds points only
in $O\setminus J(D)$, so no removed contact returns. If the
contact set is empty no operations are needed. $\blacksquare$
