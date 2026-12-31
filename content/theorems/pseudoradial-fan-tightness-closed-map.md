---
name: 'Closed maps on compact first countable spaces from a fan selection'
kind: general
concerns:
  properties: [compact, first-countable, pseudoradial, unique-sequential-limits, countable-fan-tightness]
status: lean
lean: TopologyByExample.FanTightness.closed_map
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and [countable fan tightness](../properties/countable-fan-tightness.md).
Every continuous map from a [compact](../properties/compact.md)
[first countable](../properties/first-countable.md) space to $X$ is closed.

## Proof

For $f:A\to X$ and $F$ closed in $A$, the image $f[F]$ is the
projection to $X$ of the intersection of $F\times X$ with the
[closed graph](pseudoradial-fan-tightness-closed-graph.md) of $f$.
Since $A$ is compact this projection is a closed map. $\blacksquare$
