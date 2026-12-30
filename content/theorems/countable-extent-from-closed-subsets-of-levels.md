---
name: A countable cover testing countable extent
kind: general
concerns: {properties: [countable-extent]}
status: lean
lean: TopologyByExample.ChartShrinking.level_extent
---
## Statement

Let $X$ be covered by countably many sets $B_n$. Suppose that every
subset of $B_n$ which is closed in $X$ is countable, for every $n$.
Then $X$ has [countable extent](../properties/countable-extent.md).

## Proof

If $D$ is closed and discrete in $X$, every subset of $D$ is closed
in $D$ and hence in $X$. In particular each $D\cap B_n$ is countable.
Their union is $D$. $\blacksquare$
