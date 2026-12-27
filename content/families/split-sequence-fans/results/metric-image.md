---
name: 'Metric images of the tips'
order: 15
when: [infinite]
status: lean
lean: TopologyByExample.SplitSequences.Data.metric_image
---
## Statement

Suppose $X$ is infinite. For any continuous map $f$ of the fan to
a metrizable space, there is a point $y$ such that every neighbourhood
of $y$ contains $f(p_x)$ for all but finitely many rows $x$.
In particular $f(p_x)=y$ for all but countably many $x$.

## Proof

Choose a compatible metric. The images of every sequence
of distinct tips [converge](sequences.md), so the
[cofinite limit theorem](../../../theorems/injective-sequences-cofinite-limit.md)
gives the point $y$. For each $n$, the ball of radius $1/(n+1)$
about $y$ misses the images of only finitely many tips.
Every $f(p_x)\ne y$ occurs among these countably many finite
sets of exceptions. $\blacksquare$
