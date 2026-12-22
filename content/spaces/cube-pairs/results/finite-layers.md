---
name: Compact sets meet finitely many layers
order: 1
status: lean
lean: TopologyByExample.CubePairs.finite_occupied
---
## Statement

For every compact $K\subseteq X$ the set of $n\in\mathbb N$
with $K\cap L_n\ne\varnothing$ is finite.

## Proof

Suppose the set of such $n$ is infinite. Split it into two infinite
sets. At most one belongs to $\mathcal U$ since their intersection
is empty. Take an infinite part $D\notin\mathcal U$.

For $p=(x,r)$ put $E=D$ if $r=\ast$ and
$E=D\setminus\{r\}$ otherwise. Then $E\in I$ since $E\subseteq D$.
All members of $P(p)$ agree at coordinate $E$. Thus $p$ has the
basic neighbourhood $[V]$ given by
$$
V=\{y\in C:y(E)=x(E)\}.
$$
For each $n\in E$ the two entries of every point in $L_n$ differ
at $E$, so $[V]$ misses $L_n$. Hence this neighbourhood meets at
most one layer with index in $D$.

The neighbourhoods so obtained cover $K$. A finite subcover
would meet only finitely many layers with index in $D$,
contradicting the choice of $D$. $\blacksquare$
