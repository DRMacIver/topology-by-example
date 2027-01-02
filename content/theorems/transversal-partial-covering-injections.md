---
name: 'The partial transversal dichotomy on two covering sets'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.partialAt_iff_binary
---
## Statement

Fix $x\in X$, $y\in Y$ and $z\in Z$. Let $f\colon X\to Z$ and
$g\colon Y\to Z$ be injections whose images cover $Z$. Write
$A\to x$ if every neighbourhood of $x$ contains all but finitely
many points of $A$. Suppose that for all $A\subseteq X$ and
$B\subseteq Y$,
$$
 f[A]\to z\ \Longleftrightarrow\ A\to x,
 \qquad
 g[B]\to z\ \Longleftrightarrow\ B\to y.
$$
The [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
holds at $z$ if and only if it holds at both $x$ and $y$.

## Proof

*From $x$ and $y$ to $z$.* Let $(S_n)$ be pairwise disjoint
countably infinite sets converging to $z$. Suppose no set converging
to $z$ meets infinitely many $S_n$ in infinite sets. We construct
a thinning on which every set converging to $z$ meets only finitely
many rows.

Put $P_n=f^{-1}(S_n)$. These sets are disjoint and converge to $x$,
since $f[P_n]\subseteq S_n$. We choose $U_n\subseteq P_n$, keeping
each infinite $P_n$ infinite and replacing every finite one by the
empty set. If only finitely many $P_n$ are infinite, keep them
unchanged. Then every set meets only finitely many $U_n$.

Otherwise list the infinite $P_n$ without repetition of indices.
No set converging to $x$ meets infinitely many of them in infinite
sets, since its image under $f$ would contradict the assumption
on $(S_n)$. The dichotomy at $x$ supplies a thinning of this list
with no convergent infinite partial transversal. Use it for $U_n$
at these indices. Again every set converging to $x$ meets only
finitely many $U_n$, since one point from each of infinitely many
intersections would give such a transversal.

Repeat the construction for $g^{-1}(S_n)$ at $y$, obtaining $V_n$.
Set
$$
 T_n=f[U_n]\cup g[V_n].
$$
Each $T_n$ is contained in $S_n$ and is infinite, since the two images
cover $Z$ and at least one original inverse image is infinite. For
$C\to z$, the inverse images $f^{-1}(C)$ and $g^{-1}(C)$ converge
to $x$ and $y$ respectively. Each meets only finitely many of the
corresponding retained sets. Thus $C$ meets only finitely many
$T_n$, as required.

*From $z$ to $x$ and $y$.* Suppose every thinning of disjoint rows
at $x$ admits an infinite partial transversal converging to $x$.
Each thinning of their images under $f$ pulls back to a thinning
of these rows. The image of its partial transversal converges to
$z$. The dichotomy at $z$ gives a converging set meeting infinitely
many image rows in infinite sets. Its inverse image under $f$
converges to $x$ and has the same infinite intersections there.
The argument with $g$ gives the dichotomy at $y$.
$\blacksquare$
