---
name: Compact clopen neighbourhoods at closed points
kind: general
concerns:
  properties: [pseudonormal, sigma-discrete, compact]
status: lean
lean: TopologyByExample.PseudonormalSpace.compact_clopen_nhds_of_sigmaDiscrete
---
## Statement

Let $x$ be a closed point of a [pseudonormal](../properties/pseudonormal.md)
[σ-discrete](../properties/sigma-discrete.md) space. If $K$ is a
[compact](../properties/compact.md) closed neighbourhood of $x$, every
open neighbourhood $U$ of $x$ contains a compact clopen neighbourhood
of $x$ lying in $K$.

## Proof

Choose a [continuous real function](closed-point-bumps-pseudonormal-sigma-discrete.md)
$f$ taking the value $1$ at $x$ and vanishing outside
$U\cap\operatorname{int}K$. The subspace $K$ is σ-discrete by
intersecting the discrete subspaces with $K$. It is
[strongly star-compact](compact-implies-strongly-star-compact.md), so
$f(K)$ is [countable](strongly-star-compact-sigma-discrete-imply-functionally-countable.md).
Choose $t\in(0,1)$ outside $f(K)$. Since $f$ vanishes off $K$,
$$
\{y:f(y)>t\}=\{y:f(y)\ge t\}.
$$
This set is clopen, contains $x$ and lies in $U\cap K$. It is compact
as a closed subset of $K$. $\blacksquare$
