---
name: Moving an arc into a chart while fixing a coordinate segment
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.engulf_arc
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space in which
every point is the image of zero under an open embedding
$\mathbb R^m\to X$, for a fixed $m\ge 4$. Call such embeddings charts
and use the maximum norm on $\mathbb R^m$. Fix a chart $e$ with image
$U$ and put
$$
I=[0,1],\qquad S=\{e(sv):s\in I\},
$$
where $\|v\|<1$ and some coordinate $v_i$ is zero.

Let $b\colon I\to X$ be an embedding of the form $b=C\circ a$, where
$C$ is a chart and $a(I)$ lies on finitely many affine lines inside
the open unit cube. Suppose there is a homotopy $R_t\colon I\to X$
from $b$ to a map into $U$, with
$$
b(s)\in S\quad\Longrightarrow\quad R_t(s)\in U\quad(t\in I).
$$
Then there is an isotopy $H_t$ from the identity fixing $S$ pointwise
throughout, with $H_1(b(I))\subseteq U$. Each $H_t$ is a homeomorphism
of $X$, and $H_t(x)$ and $H_t^{-1}(x)$ are continuous in $(t,x)$.

## Proof

We will alter the homotopy so all its nonconstant tracks stay in a
compact subset of $X\setminus S$.

*Avoiding a line.* A continuous $f\colon I^2\to\mathbb R^m$ can
be approximated uniformly by maps missing $\mathbb R v$. To see
this, approximate $f_i$ by a continuous scalar function $p$ whose
zeros lie in a finite union of lines in the parameter plane.
Use the [minimum of cones](isotopy-avoidance-coordinate-hyperplanes.md)
before any truncation, so each zero lies on one of finitely many
square boundaries, possibly reduced to a point.

Independently approximate $f$ by a continuous $q$ each of whose
coordinates selects from finitely many affine formulas, using
[the same type of approximation](isotopy-approximation-on-lines.md).
Thus $q(p^{-1}(0))$ is contained in a finite union of affine lines.
An arbitrarily small translation of $q$ makes this image miss the
subspace spanned by $v$ and the $i$th coordinate vector. Indeed, the
forbidden translations are contained in finitely many affine spaces
of dimension at most three. In the translated map replace coordinate
$i$ by $p$. A point on $\mathbb R v$ would require $p=0$ and the
translated value before replacement to lie in the excluded subspace.

*Changing the tracks.* The set $N$ of $s$ for which the entire track
lies in $U$ is open, by compactness of $I$. Choose an open $W$ in
$I$ with
$$
b^{-1}(S)\subseteq W\subseteq\overline W\subseteq N.
$$
Write $R(t,s)=R_t(s)$ and $A=I\times(I\setminus W)$. The compact
set $A\cap R^{-1}(S)$ is disjoint from the initial edge $t=0$.
Choose an open neighbourhood $T$ of this set whose closure misses
that edge and maps under $R$ inside the image of the open unit cube
under $e$.

Extend $e^{-1}$ from the image of the closed unit cube to a continuous
$w\colon X\to\mathbb R^m$ by the Tietze extension theorem. Approximate
$wR$ by a map $q$ missing $\mathbb R v$. Choose a continuous
$\lambda\colon I^2\to[0,1]$ equal to one on $\overline T$, zero on
the initial edge and zero wherever $R$ lies outside the image of
the open unit cube. Where $R$ lies in the image of the closed cube
put
$$
G=e\big((1-\lambda)wR+\lambda q\big),
$$
and elsewhere retain $G=R$. The formulas agree on the boundary.
Thus $G$ is continuous, starts at $b$ and still takes values in $U$
wherever $R$ did. On $T$ it misses $S$ by construction. The compact
set $R(A\setminus T)$ misses $S$, so for a sufficiently close
approximation $G$ misses $S$ throughout $A$.

*Stopping some tracks.* Take a continuous $\alpha\colon I\to I$ zero
on $\overline W$ and one off $N$. Then
$$
J_t(s)=G(\alpha(s)t,s)
$$
starts at $b$ and ends in $U$. Its tracks from $W$ are constant,
and the remaining tracks lie in the compact set $G(A)$ disjoint
from $S$. By [ambient approximation along a homotopy](manifold-homotopy-on-lines.md),
there is an isotopy fixing $S$ and carrying $b$ arbitrarily close
to $J_1$. Since $J_1(I)$ is compact and lies in $U$, sufficiently
close approximation gives the required conclusion. $\blacksquare$
