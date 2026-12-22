---
name: Every point specialises to an unmarked point when all closed points are omitted
kind: general
concerns: {properties: [compact, t0, has-closed-point, pseudonormal]}
status: lean
lean: TopologyByExample.MarkedFibres.Moving.Marks.escape
---
## Statement

Let $P$ be a set of [moving marks](infinite-moving-marked-indiscrete-fibres.md)
in a [compact](../properties/compact.md) [T₀](../properties/t0.md) space $X$.
If no closed point is marked, every point specialises to an unmarked point.

## Proof

For $x\in X$ the closure of $\{x\}$ is a nonempty compact T₀
space. It has a [closed point](compact-t0-nonempty-implies-has-closed-point.md),
which is also closed in $X$ and therefore unmarked. $\blacksquare$
