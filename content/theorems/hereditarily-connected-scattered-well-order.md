---
name: Hereditarily connected scattered spaces and well-orders
kind: general
concerns: {properties: [hereditarily-connected, scattered, artinian, t0]}
status: lean
lean: TopologyByExample.OrdinalLower.characterization
---
## Statement

A space $X$ is [hereditarily connected](../properties/hereditarily-connected.md)
and [scattered](../properties/scattered.md) if and only if $X$ admits a
well-order whose lower sets are precisely the open sets. A set is lower if
it contains every predecessor of each of its points.

## Proof

Suppose first that $X$ is hereditarily connected and scattered. Put
$x\leq y$ if every open set containing $y$ contains $x$. This is a
preorder, total by hereditary connectedness and antisymmetric because
[scattered spaces are T₀](scattered-implies-t0.md).

Take a nonempty subset $S$ and a point $m$ isolated in $S$. Every member
of $S$ below $m$ belongs to every neighbourhood of $m$. One such
neighbourhood meets $S$ only in $m$, so $m$ is least in $S$. Thus the
order is a well-order.

Every open set is lower. Conversely, if $U$ is a proper lower set, let
$b$ be the least point outside $U$. Then
$$
X\setminus U=\{y:b\leq y\}=\overline{\{b\}},
$$
so $U$ is open.

In the other direction, the lower sets of any linear order form a chain
under inclusion, giving hereditary connectedness. In a well-order each
nonempty subset has a least element $m$, which is isolated in that subset
by the open set $\{x:x\leq m\}$. This gives scatteredness. $\blacksquare$
