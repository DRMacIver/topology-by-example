---
name: 'Products of two $\alpha_1$ spaces are $\alpha_1$'
kind: transfer
operator: product
rule: all-implies
property: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_prod
---
## Statement

If $X$ and $Y$ have [property $\alpha_1$](../properties/alpha-1.md),
then so does $X\times Y$.

## Proof

Let $S_n$ be countably infinite sets converging to $(x,y)$. We shall
delete finitely many points of each $S_n$ to obtain a union converging
to $(x,y)$.

*Controlling the first coordinate.* Write $P_n$ for the first projection
of $S_n$. For each neighbourhood $U$ of $x$, the set $P_n\setminus U$
is finite, as it is the projection of $S_n\setminus(U\times Y)$.
Choose a countable set $A\subseteq X$ such that
$P_n\setminus A$ is finite for each $n$ and $A\setminus U$ is finite
for each such $U$. If all $P_n$ are finite take $A=\emptyset$.
Otherwise replace each finite $P_n$ by a fixed infinite one and apply
$\alpha_1$ to the resulting sequence.

Call a value $a$ exceptional if some neighbourhood of $x$ omits $a$.
Only finitely many points of each $S_n$ can have first coordinate $a$
in that case. Choose an injection $i\colon A\to\mathbb N$. From $S_n$
delete the points with exceptional first coordinate $a$ for which
either $a\notin A$ or $a\in A$ and $i(a)\le n$. This costs only
finitely many points, since $P_n\setminus A$ and
$\{a\in A:i(a)\le n\}$ are finite.

In the union of the remaining sets each exceptional value in $A$
occurs as first coordinate only finitely often, since $a$ can occur
only for $n<i(a)$. For any neighbourhood $U$ of $x$ the first
coordinates outside $U$ all belong to the finite set $A\setminus U$
and are exceptional. Thus only finitely many points lie outside
$U\times Y$.

*Controlling both coordinates.* Exchange the roles of $x$ and $y$
and make the corresponding deletions for the second projection.
After both deletions the union is countably infinite and contains
all but finitely many points of each $S_n$. Outside a basic neighbourhood
$U\times V$ each point lies outside $U\times Y$ or outside $X\times V$,
so there are only finitely many such points. $\blacksquare$
