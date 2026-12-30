---
name: A two-sphere at each point of a circle
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SphereNecklace.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.SphereNecklace.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SphereNecklace.nontrivial}
lean:
  type: TopologyByExample.SphereNecklace.Space
  module: TopologyByExample.Spaces.SphereNecklace
forms:
  subject: the circle with a two-sphere attached at each point
---
## Definition

Take the [circle](../circle/index.md) $S^1$ and the
[two-sphere](../sphere/index.md) $S^2$, with south poles $p$ and
$q$ respectively. On the set $S^1\times S^2$, declare $U$ open
if and only if
$$
\{x:(x,q)\in U\}\quad\text{is open in } S^1
$$
and, for every $x\in S^1$,
$$
\{y:(x,y)\in U\}\quad\text{is open in } S^2.
$$
Thus each point $(x,q)$ of the circle $S^1\times\{q\}$ has a
sphere of its own, attached by its south pole.

## Description

This [CW-complex](cw-complex.md) has at most three closed cells
through any point. This makes it [symmetrizable](symmetrizable.md)
and [weakly first countable](weakly-first-countable.md).

Every neighbourhood of $(p,q)$ meets infinitely many of the
attached spheres away from their poles. Thus this point
[has no compact neighbourhood](locally-compact.md).
