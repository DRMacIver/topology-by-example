---
name: A continuous map on a punctured ccc complex takes only countably many values off some σ-compact set
kind: general
concerns: {properties: [countable-chain-condition, corson-compact, sigma-compact, projectively-sigma-compact]}
status: lean
lean: TopologyByExample.Independence.Punctured.sigma_core
---
## Statement

Let $X=X(\mathcal C)$ be the [punctured space of a ccc complex](punctured-ccc-complex-extent.md).
For every continuous $f:X\to Y$ into a [second countable](../properties/second-countable.md)
[Hausdorff](../properties/t2.md) space
there is a [σ-compact](../properties/sigma-compact.md) subset $H$ such
that $f(X\setminus H)$ is countable.

## Proof

Choose a countable coordinate set $S$ [controlling deletions](punctured-ccc-complex-deletions.md).
Let $H$ consist of all points with some coordinate in $S$ present.
Requiring a fixed coordinate to be present gives a closed subset of
the original compactum, so $H$ is σ-compact.

Outside $H$, deleting all but one present coordinate leaves the value
of $f$ unchanged. For each value assumed there, choose one such
singleton support. The open sets requiring the corresponding
coordinates to be present are pairwise disjoint. Indeed, a point
containing two chosen coordinates could be trimmed to that pair, and
then to either singleton without changing the value at the pair. This
would contradict the distinct values on the two singletons. By ccc
there are only countably many such values. $\blacksquare$
