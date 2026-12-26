---
name: 'Density in the countable power'
status: lean
lean: TopologyByExample.OrbitRepetition.denseRange
order: 1
---
## Statement

The subspace $R(X)$ is dense in $X^{\mathbb N}$.

## Proof

Fix [one repetition](../values/nonempty.md) $x\in R(X)$. Changing a
finite set of entries leaves infinitely many visits to every orbit.
For $y\in X^{\mathbb N}$ let $T_n(y)$ use the first $n$ entries of $y$
and the remaining entries of $x$. Then $T_n(y)\in R(X)$ and
$T_n(y)\to y$ coordinatewise. $\blacksquare$
