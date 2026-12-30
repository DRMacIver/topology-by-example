---
name: 'Orbits of a compact fan with an apex of uncountable character'
kind: general
concerns:
  properties: [first-countable, totally-disconnected, finitely-many-orbits]
status: lean
lean: TopologyByExample.OstaszewskiFan.finite_orbits
---
## Statement

Suppose $X$ is [first countable](../properties/first-countable.md)
and [totally disconnected](../properties/totally-disconnected.md).
Let $F(X)$ be the [one-point compactification](../operators/one-point-compactification.md)
of $X\times(0,1]$. Suppose $F(X)$ is not first countable. If $F(X)$ has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
then so does $X$.

## Proof

All points of the open cylinder have a countable neighbourhood basis.
The apex must therefore be the unique point without one, so every
homeomorphism of $F(X)$ fixes it.

In the remaining cylinder the components are precisely
$\{x\}\times(0,1]$. Indeed each is connected, and a connected set
projects to a singleton in $X$. Thus a homeomorphism $h$ of the fan
induces a permutation $g$ of the base. It is continuous, since
$g(x)$ is the first coordinate of $h(x,1)$. Its inverse comes from
$h^{-1}$ in the same way.

If the endpoints $(x,1)$ and $(y,1)$ are in the same orbit in the fan,
then $x$ and $y$ are in the same orbit in the base. Hence the base has
at most as many orbits as the fan. $\blacksquare$
