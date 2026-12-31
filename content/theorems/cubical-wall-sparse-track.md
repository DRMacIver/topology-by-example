---
name: Moving a subset of a cubical wall off a topological image of a plane set
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Sphere.clear_sparse
---
## Statement

Let $S\subseteq\mathbb R^3$ be a
[cubical wall of Euler characteristic two](cubical-wall-cuts.md).
Let $a,b\in S$ have rational coordinates and distinct first
coordinates. Let $P,Q\subseteq S$ be compact connected sets
each containing $a,b$. Suppose $P$ lies in finitely many lines
each given by fixing two coordinates to rational values.

Let $D\subseteq\mathbb R^2\times\{0\}$ be compact with empty
interior in that plane, and $J$ a homeomorphism of $\mathbb R^3$.
Suppose $P\cap Q$ misses $J(D)$. For every open $O$ containing
$S\setminus\{a,b\}$ there is a homeomorphism $g$ of $\mathbb R^3$,
supported in a compact subset of $O$ and given by
[finitely many affine formulas](finite-affine-shear.md), with
$$
g(a)=a,\qquad g(b)=b,\qquad g(P)\cap J(D)=\varnothing.
$$

## Proof

The two compact sets $D\cap J^{-1}(P)$ and $D\cap J^{-1}(Q)$
are disjoint. [Split the plane set](sparse-plane-splitting.md)
as $D=E\cup F$ with both sets compact, $J(E)$ missing $P$ and
$J(F)$ missing $Q$, and with all three coordinate projections
of $E\cap F$ nowhere dense.

The connected set $P\cup Q$ misses $J(E\cap F)$. Its first
coordinate takes at least two values. All contacts of $S$ with
$J(E\cap F)$ lie in $O$, since neither endpoint is a contact.
By [wall avoidance](cubical-wall-avoidance.md) there is another
such wall $T$ with
$$
P\cup Q\subseteq T\subseteq S\cup O,\qquad
T\cap J(E\cap F)=\varnothing.
$$

Now $T\cap J(E)$ and $T\cap J(F)$ are disjoint compact sets
covering the contacts of $T$ with $J(D)$. The first misses $P$,
the second misses $Q$, and $O$ contains $T\setminus\{a,b\}$.
By [clearing the wall](cubical-wall-clearance.md) there is a
homeomorphism $h$ with the prescribed support and finite list of
formulas, fixing $a,b$ and sending $J(D)$ off $P$.

Take $g=h^{-1}$. Its support is unchanged and the
[inverse again has finitely many affine formulas](finite-affine-inverse.md).
$\blacksquare$
