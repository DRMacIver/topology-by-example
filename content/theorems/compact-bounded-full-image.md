---
name: "A compact set carrying the entire image"
kind: general
concerns: {properties: [compact-bounded, second-countable, t2]}
status: lean
lean: TopologyByExample.CompactBoundedSpace.exists_compact_image
---
## Statement

Let $X$ be [compact-bounded](../properties/compact-bounded.md)
and $Y$ [second countable](../properties/second-countable.md) and
[Hausdorff](../properties/t2.md). For each continuous $f\colon X\to Y$ there
is a compact $K\subseteq X$ such that $f(K)=f(X)$.

## Proof

Regard $f$ as a map onto $f(X)$. The latter space is second
countable, so the nonempty members of a countable base give a countable
$\pi$-base. There is a [compact set with dense image](compact-bounded-dense-range.md).
Its image is compact in a Hausdorff space, hence closed, and therefore all of $f(X)$. $\blacksquare$
