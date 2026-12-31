---
name: Limit point compactness from clopen bases at closed points
kind: general
concerns:
  properties: [pseudonormal, limit-point-compact, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.PseudonormalSpace.limitPointCompact_of_clopen_basis
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md). Suppose each
closed point has a clopen neighbourhood base, and every locally
constant map $X\to\mathbb N$ has finite image. Then $X$ is
[limit point compact](../properties/limit-point-compact.md).

## Proof

If an infinite set has no accumulation point, choose countably many
distinct points $x_n$ in it. Their set is closed and discrete. Indeed,
every point of $X$ has a neighbourhood containing none of the $x_n$
other than possibly the point itself. In particular each $x_n$ is
closed. A [locally constant map](closed-discrete-sequence-locally-constant.md)
can therefore take $x_n$ to $n$ for every $n$, contrary to the
finite image hypothesis. $\blacksquare$

## Consequence

The space has [countable extent](limit-point-compact-implies-countable-extent.md)
and is therefore
[collectionwise Hausdorff](pseudonormal-countable-extent-implies-collectionwise-hausdorff.md).
