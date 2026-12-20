---
name: "Recognising an infinite cyclic fundamental group by a unique circle"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, abelian-fundamental-group, finite-fundamental-group], spaces: [circle]}
status: lean
lean: TopologyByExample.CurveRank.component
---
## Statement

Suppose $X$ satisfies either of the following conditions.

* $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) and has
  [dimension at most one](../properties/dim-at-most-one.md).
* $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

For $x\in X$ the following are equivalent.

1. Exactly one subset of the path component of $x$ is the image of a
   continuous injection from the [circle](../spaces/circle/index.md).
2. The fundamental group $\pi_1(X,x)$ is infinite cyclic.
3. The fundamental group $\pi_1(X,x)$ is nontrivial and
   [abelian](../properties/abelian-fundamental-group.md).

## Proof

In the first case any parametrisation of the unique circle image by a
continuous injection [induces an isomorphism](curve-unique-circle-loops.md)
on fundamental groups. Changing basepoint along a path to $x$ gives
the [infinite cyclic group](../spaces/circle/finite-fundamental-group.md),
which is nontrivial and abelian.

Conversely, nontriviality [ensures existence](curve-no-circle-trivial-fundamental.md)
of an injective circle image in this path component. If the group is
abelian, [commutativity forces any two such images to coincide](curve-commuting-circles.md). $\blacksquare$
