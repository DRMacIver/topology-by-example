---
name: 'Analytic neighbourhood avoidance gives an analytic orthogonal of convergence'
kind: general
concerns:
  properties: [frechet-urysohn, countable]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.analytic_orth_limitIdeal
---
## Statement

Let $X$ be a countable
[Fréchet–Urysohn space](../properties/frechet-urysohn.md) and fix
$x\in X$. Write $\mathcal C_x$ for the sets converging to $x$,
meaning that each neighbourhood of $x$ misses only finitely many of
their points. Let $\mathcal J_x$ consist of the subsets of $X$
disjoint from some neighbourhood of $x$.

If $\mathcal J_x$ is [analytic](../glossary/analytic-and-projective-sets.md)
in $2^X$, then so is the [orthogonal](transversal-orthogonal-ideal.md)
$\mathcal C_x^\perp$. Here sets are identified with their characteristic
functions.

## Proof

For each finite $F\subseteq X$ the map $B\mapsto B\setminus F$
on $2^X$ is continuous, since it sets the bits in $F$ to zero
and leaves all other bits unchanged. By the
[finite deletion criterion](transversal-convergence-kernel.md),
$$
 \mathcal C_x^\perp=
 \bigcup_{F\subseteq X\text{ finite}}
 \{B\subseteq X\mid B\setminus F\in\mathcal J_x\}.
$$
There are only countably many finite $F$. Write $\mathcal J_x$
as the projection of a closed set $P$ in
$2^X\times\mathbb N^{\mathbb N}$. For each $F$ the condition
$(B\setminus F,p)\in P$ is closed in $(B,p)$. Use the first digit
of a parameter to select $F$ from an enumeration with repetitions
and its tail to give $p$. This is still a closed condition, since
fixing the first digit gives a clopen piece. Its projection is the
desired union. $\blacksquare$

## Reading sets through an enumeration

Let $f\colon\mathbb N\to X$ be surjective, with repetitions allowed.
For any family $\mathcal A\subseteq 2^X$ put
$$
 \mathcal A_f=\{I\subseteq\mathbb N\mid f[I]\in\mathcal A\}.
$$
If $\mathcal A_f$ is analytic in
[Cantor space](../spaces/cantor-set/index.md), then $\mathcal A$
is analytic. Indeed the map $B\mapsto f^{-1}(B)$ is continuous,
repeating the bit at each point of $X$ throughout its fibre.
Surjectivity gives $f[f^{-1}(B)]=B$, so $\mathcal A$ is the
preimage of $\mathcal A_f$. This applies both to $\mathcal J_x$
and to $\mathcal C_x$. $\blacksquare$
