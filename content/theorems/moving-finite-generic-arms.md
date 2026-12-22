---
name: Moving marked closed points above a two-point chain
kind: general
concerns:
  properties: [finite, t0, at-least-four-points, has-generic-point, dim-at-most-one,
    has-isolated-point, has-closed-point, collectionwise-hausdorff,
    has-cut-point, abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.MarkedFibres.moving_fan
---
## Statement

There are finite [T₀ spaces](../properties/t0.md) with a
[generic point](../properties/has-generic-point.md) and
[moving marks](moving-marked-indiscrete-fibres.md) with the following
three combinations.

| [Dimension at most one](../properties/dim-at-most-one.md) | Every closed point marked |
| --- | --- |
| Yes | Yes |
| No | Yes |
| No | No |

In each case there are at least four points, with a nonclosed isolated
point and two distinct marked closed points sharing a generisation.
No isolated point or cut point is marked. The homeomorphism group is
abelian and fixes each unmarked point.

## Proof

Order the space by specialisation, with the open sets downward closed.
Write $S$ for a two-point chain and $1$ for a singleton. Start with a
copy of $S$ below every point of the following upper part. Here
$\sqcup$ denotes disjoint sum.

* Use $1\sqcup 1$ and exchange the two points.
* Use two copies of $S\sqcup 1$ and exchange the copies.
* Use $S\sqcup(1\sqcup 1)$ and exchange the two singleton summands.

Fix the initial chain and mark precisely the points moved by the
exchange. The least point is generic and is the only isolated point.
Every closed point lies in the upper part. Only the last construction
leaves one of them unmarked. Deleting any point leaves at least one
point of the initial chain comparable with all remaining points, so
there are no cut points.

The two members of the initial chain are individually fixed since
each is the least point after its predecessors have been removed.
In the upper part the component types are singletons and two-point
chains. Each type occurs at most twice and is rigid. Thus the group
is abelian and fixes every unmarked point.

In the first construction choose one member of an open cover for
each closed point. These two sets cover the space. In each of the
other constructions take the least open
neighbourhoods of all closed points. They cover the space, and each
closed point belongs to just one member of the cover. Any open
shrinking that still covers therefore has at least three members
containing the generic point. $\blacksquare$
