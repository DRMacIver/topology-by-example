---
name: 'Countable fundamental group and small loops'
kind: general
concerns: {properties: [compact, first-countable, dim-at-most-one, locally-path-connected, path-connected, semilocally-simply-connected]}
status: lean
lean: TopologyByExample.semiSimple_iff_countable_fundamentalGroup_of_curve
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md),
[first countable](../properties/first-countable.md) Hausdorff space,
[path connected](../properties/path-connected.md) and
[locally path connected](../properties/locally-path-connected.md), of
[covering dimension at most one](../properties/dim-at-most-one.md).
Then $X$ is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if and only if $\pi_1(X,x)$ is countable for a given $x\in X$.

## Proof

*From semilocal simple connectivity.* The
[fundamental group is finitely generated](compact-hausdorff-locally-path-connected-semilocally-simple-fg-fundamental.md)
and thus countable.

*From countability.* The abelianisation $H_1(X;\mathbb Z)$ is countable.
Apply the [integral criterion](curve-countable-integral-homology.md). $\blacksquare$
