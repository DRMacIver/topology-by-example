---
name: Proper maps into neighbourhoods in the countable power of the line
kind: general
concerns:
  properties: [countable-dimensional, finite-dimensional, paracompact]
status: lean
lean: TopologyByExample.Gate.proper_into_real_power_nhds
---
## Statement

For any neighbourhood $U$ of a point in $\mathbb R^{\mathbb N}$ with
the product topology there is a proper map $[0,\infty)^{\mathbb N}\to U$.
A *proper map* is a continuous closed map with compact fibres.

## Proof

Let $a$ be the given point. Choose $N$ such that every sequence agreeing
with $a$ on indices below $N$ belongs to $U$, using a basic open
neighbourhood at $a$. Send $x$ to
$$
(a_0,\ldots,a_{N-1},x_0,x_1,\ldots).
$$
Deleting the first $N$ coordinates gives a continuous inverse on the
image. The image is closed, since it is defined by the coordinate
equalities below $N$ and nonnegativity of the remaining coordinates.
The map is therefore closed and each fibre has at most one point.
$\blacksquare$

## Consequences

There is no proper map from $U$ into a
[countable-dimensional space](ray-power-proper-countable-dimension.md),
a [finite-dimensional space](ray-power-proper-finite-dimension.md) or
a [normal paracompact space with Haver's property $C$](ray-power-proper-haver.md).
Indeed, composing with the displayed closed embedding would give a
proper map from the product of rays to that space. The composition
is closed, and its fibres are homeomorphic to closed subspaces of
the compact fibres of the proposed map.
