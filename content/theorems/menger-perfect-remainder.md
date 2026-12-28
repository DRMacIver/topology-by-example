---
name: A perfect set in the dense complement of a dense Menger subspace
kind: general
status: lean
lean: TopologyByExample.CDHBernstein.remainder
concerns:
  properties: [menger, second-countable, normal]
---
## Statement

Let $V$ be a nonempty second countable normal Hausdorff space.
If $X\subseteq V$ is [Menger](../properties/menger.md) and both
$X$ and $Y=V\setminus X$ are dense in $V$, then $Y$ contains a
nonempty *perfect set*, a closed subset of $V$ without isolated points.

## Proof

We first build increasing nonempty closed sets $F_n\subseteq Y$
such that each point of $F_n$ is an accumulation point of $F_{n+1}$.
The Menger property will let us keep these accumulation points
while ensuring that the final closure misses $X$.

*Enlarging closed sets.* Start with a singleton in $Y$.
Given a nonempty closed $F\subseteq Y$, enumerate a base $(B_i)$ of $V$
with repetitions if necessary. Whenever $B_i$ meets $F$, remove from
$B_i$ all $\overline{B_j}$ for $j\le i$ with $\overline{B_j}\cap F=\varnothing$.
The remaining open set meets $F$ and hence is nonempty. By density of
$X$ its part outside $F$ is nonempty and open. Choose a point of $Y$
in that part.

Let $F'$ be the closure of $F$ together with all the chosen points.
Each $x\notin F$ lies in some $B_j$ whose closure misses $F$, by
regularity. That neighbourhood meets only finitely many chosen points,
so $x$ belongs to $F'$ only if it was itself chosen.
Thus $F'\subseteq Y$, and each point of $F$ is an accumulation point of
$F'$ by the choices in its basic neighbourhoods. Iteration gives $(F_n)$.

*Separating the final closure from $X$.* At stage $n$ cover $X$ by
the sets $X\setminus\overline W$, where $W$ ranges over open
neighbourhoods of $F_n$ in $V$. Normality gives a cover.
Use the Menger property to make finite selections whose union covers $X$.
Let $W_n$ be the intersection of the corresponding finitely many $W$
at stage $n$, taking $V$ for an empty intersection.
Then $F_n\subseteq W_n$ and $\bigcap_n\overline{W_n}$ misses $X$.

*The perfect set.* Put
$$
A=\bigcup_n\left(F_n\cap\bigcap_{m<n} W_m\right).
$$
It contains $F_0$ and lies in every $W_m$ since $(F_n)$ is increasing.
A point contributed at stage $n$ lies in the open set
$\bigcap_{m\le n} W_m$ and is an accumulation point of $F_{n+1}$,
hence of $A$. Thus $\overline A$ has no isolated points. It is a
nonempty perfect subset of $\bigcap_m\overline{W_m}\subseteq Y$. $\blacksquare$
