---
name: 'The height of the $G_\delta$ modification'
kind: general
concerns: {properties: [finite-dimensional, t1, almost-hereditarily-lindelof, gdelta-points]}
status: lean
lean: TopologyByExample.DeltaHeight.exhaustion
---
## Statement

Suppose $X$ is a [$T_1$](../properties/t1.md) space of
[covering dimension](../properties/finite-dimensional.md) at most $d$
and every subspace is
[almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md).
Let $A_0,A_1,\ldots$ be subsets of $X$ such that for every
$x\in A_{n+1}$, every $G_\delta$ set containing $x$ meets
$A_n\setminus\{x\}$. Then $A_{d+1}=\varnothing$.

In particular, making the $G_\delta$ sets a basis gives a scattered space
of height at most $d+1$. Every nonempty subset has a relative
[$G_\delta$ point](../properties/gdelta-points.md), since otherwise
the constant sequence of that subset would violate the bound.

## Proof

Fix $E\subseteq X$ and $x\in E$. For each open neighbourhood $V$ of $x$,
put $W_V=E\setminus\overline{E\cap V}$. Countably many of the closures
of the $W_V$ in $E$ cover their union. Each such closure misses the
corresponding $V$. Intersecting these countably many $V$ gives a
$G_\delta$ set $G$ containing $x$ with
$$ E\cap G\subseteq\overline{E\cap V} $$
for **every** open neighbourhood $V$ of $x$.

We show by induction that every $G_\delta$ set $E$ meeting $A_n$ contains
$n+1$ distinct points whose open neighbourhoods always have a common
point in $E$. For $n=0$, take any point of $E\cap A_0$.

For the induction step, choose $x\in E\cap A_{n+1}$ and take $G$ as
above. Then $(E\cap G)\setminus\{x\}$ is a $G_\delta$ set meeting $A_n$.
Find $n+1$ points there by induction, and adjoin $x$. Every intersection
of open neighbourhoods of the first $n+1$ points meets $E\cap G$, so
meets $E\cap V$ for each open neighbourhood $V$ of $x$.

If $A_{d+1}$ were nonempty, taking $E=X$ would produce $d+2$ such
points. Their singletons are disjoint closed sets and therefore admit
open expansions with empty intersection. Indeed, cover $X$ by the $d+2$
open sets each omitting just the other $d+1$ points. Shrink this cover
to one of multiplicity at most $d+1$. Each point must stay in the only
member containing it, a contradiction. $\blacksquare$
