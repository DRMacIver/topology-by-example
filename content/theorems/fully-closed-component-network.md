---
name: 'A countable network from components over a countable basis'
kind: general
concerns:
  properties: [t2, locally-connected, countable-spread, second-countable, countable-network]
status: lean
lean: TopologyByExample.FullyClosedMaps.network
---
## Statement

Let $f:X\to Y$ be a continuous closed map with $X$
[Hausdorff](../properties/t2.md),
[locally connected](../properties/locally-connected.md) and of
[countable spread](../properties/countable-spread.md). Suppose
$Y$ is [second countable](../properties/second-countable.md).
If only countably many fibres have more than two points and each
of those fibres has a [countable network](../properties/countable-network.md),
then $X$ has a countable network.

## Proof

For each member $B$ of a countable basis of $Y$, take the components
of $f^{-1}[B]$. They are open by local connectedness and pairwise
disjoint, hence countable in number. Add countable networks for
the exceptional fibres. This gives a countable family.

Let $U$ be open about $x$. The added networks suffice when $x$ lies
in an exceptional fibre. Otherwise, if the whole fibre at $x$ lies
in $U$, choose $B$ containing $f(x)$ inside $Y\setminus f[X\setminus U]$.
The component of $x$ in $f^{-1}[B]$ lies in $U$.

In the remaining case the fibre is $\{x,z\}$ with $z\notin U$.
Choose disjoint open neighbourhoods $V,W$ of $x,z$ respectively,
with $V\subseteq U$. Apply the same closed-map argument to $V\cup W$.
The component of $x$ in the resulting $f^{-1}[B]$ stays in $V$,
so it lies in $U$ as required. $\blacksquare$
