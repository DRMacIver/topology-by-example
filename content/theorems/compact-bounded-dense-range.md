---
name: "A compact set with dense image"
kind: general
concerns: {properties: [compact-bounded, countable-pi-weight]}
status: lean
lean: TopologyByExample.CompactBoundedSpace.exists_compact_dense_image
---
## Statement

Let $f\colon X\to Y$ be continuous with dense range. If $X$ is
[compact-bounded](../properties/compact-bounded.md) and $Y$ has
[countable $\pi$-weight](../properties/countable-pi-weight.md),
some compact $K\subseteq X$ has dense image in $Y$.

## Proof

For $Y=\varnothing$ take $K=\varnothing$. Otherwise list a
countable $\pi$-base of $Y$ as a sequence, repeating members if necessary.
Each inverse image is nonempty and open. Choose a compact $K$ meeting
them all. Every nonempty open subset of $Y$ contains a member of the
$\pi$-base and hence meets $f(K)$. $\blacksquare$
