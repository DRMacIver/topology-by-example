---
name: 'Small pseudocharacter on the first derivative of a compactum gives $\alpha_1$'
kind: general
concerns:
  properties: [alpha-1, compact, t2, gdelta-points]
status: lean
lean: TopologyByExample.Alpha.one_of_compact_derived_psi
---
## Statement

Let $F$ be a compact subspace of a [Hausdorff](../properties/t2.md)
space $X$. If
$$
\psi(F\cap X')<\mathfrak b,
$$
then $F$ has [$\alpha_1$](../properties/alpha-1.md).
Here $X'$ is the [first derivative](../glossary/cantor-bendixson-derivative.md)
of $X$, $\mathfrak b$ is the
[bounding number](bounding-dominating-splitting-numbers.md), and
$\psi$ is pseudocharacter, the least infinite cardinal bounding
the number of open sets needed to isolate each point by intersection.

## Proof

Fix $x\in F$ and put $D=F\cap X'$. This is compact. If $x\in D$,
express $\{x\}$ as the intersection of at most $\psi(D)$ relatively
open sets in $D$. Their complements give a compact cover of
$D\setminus\{x\}$. If $x\notin D$, one compact set suffices.
By taking finitely many open sets on each member of this compact
cover, the Lindelöf degree of $D\setminus\{x\}$ is at most $\psi(D)$.

Given countably infinite $S_n\subseteq F$ converging to $x$, use
the [punctured-fibre thinning argument](alpha-punctured-fibre.md)
to obtain $A\subseteq\bigcup_n S_n$ almost containing every $S_n$
and meeting some neighbourhood of each $z\in F\setminus\{x\}$
only finitely.

For an open neighbourhood $U$ of $x$, finitely many of these
neighbourhoods cover the compact set $F\setminus U$. Hence
$A\setminus U$ is finite. Thus $A$ converges to $x$ as required.
$\blacksquare$

In particular a compact Hausdorff space whose first derivative has
[$G_\delta$ points](../properties/gdelta-points.md) has $\alpha_1$.
The bound is [sharp even for separable rank-three compacta](alpha-open-sequence-threshold.md).
