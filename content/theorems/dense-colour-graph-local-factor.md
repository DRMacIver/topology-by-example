---
name: Local factorization through the colour space
kind: general
concerns: {properties: [second-countable, t0, baire, p-space]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.factor_inside
---
## Statement

Suppose $X\subseteq D\times Y$ is a graph over a subset of a
Baire P-space $D$, with $Y$ regular and second countable. Assume
each $y\in Y$ occurs above every nonempty open subset of $D$.

Let $Z$ be second countable and $T_0$. For any continuous map
$f:X\to Z$ and any nonempty open $W\subseteq D$ there is a
nonempty open $U\subseteq W$ and a continuous $F:Y\to Z$ with
$$
f(d,y)=F(y)\qquad((d,y)\in X,\ d\in U).
$$
If $f$ is open then $F$ is open too.

## Proof

Write $B_n$ for a countable basis of $Z$. Each $f^{-1}(B_n)$
is the trace of a countable union of open rectangles, using a
countable basis in $Y$ and merging rectangles with the same
vertical side. The boundaries of all the horizontal sides are
closed nowhere dense. By Baireness there is a point of $W$
outside every such boundary. Since $D$ is a P-space, a single
open neighbourhood $U$ of this point inside $W$ decides membership
in all the horizontal sides.

Consequently on $U$ membership in $f^{-1}(B_n)$ is equivalent to
$y\in V_n$ for some open $V_n\subseteq Y$. For each $y$ choose
one graph point over $U$ of colour $y$ and define $F(y)$ to be
its image. The $T_0$ hypothesis makes this independent of the
choice, and $F^{-1}(B_n)=V_n$ gives continuity. For each open
$V\subseteq Y$ we have $F(V)=f(X\cap(U\times V))$. $\blacksquare$
