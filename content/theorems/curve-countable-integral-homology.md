---
name: 'Countable integral first homology and small loops'
kind: general
concerns: {properties: [compact, first-countable, dim-at-most-one, locally-path-connected, path-connected, semilocally-simply-connected]}
status: lean
lean: TopologyByExample.semiSimple_iff_countable_firstHomology_of_curve
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md),
[first countable](../properties/first-countable.md) Hausdorff space,
[path connected](../properties/path-connected.md) and
[locally path connected](../properties/locally-path-connected.md), of
[covering dimension at most one](../properties/dim-at-most-one.md).
Then $X$ is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if and only if $H_1(X;\mathbb Z)$ is countable.

## Proof

*From semilocal simple connectivity.* The
[fundamental group is finitely generated](compact-hausdorff-locally-path-connected-semilocally-simple-fg-fundamental.md),
so its abelianisation $H_1(X;\mathbb Z)$ is countable.

*From countability.* The rational first homology group is obtained from integral first
homology by tensoring with $\mathbb Q$. It is a quotient of a group of finite sums
of formal pairs drawn from two countable sets and is therefore countable.
Apply the [rational criterion](curve-countable-rational-homology.md). $\blacksquare$
