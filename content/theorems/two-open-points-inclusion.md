---
name: A pseudocircle obstructs the contraction of every neighbourhood
kind: general
concerns:
  properties: [totally-separated, semilocally-contractible, contractible]
  operators: [two-open-points]
  spaces: [pseudocircle]
status: lean
lean: TopologyByExample.TwoOpenPoints.not_nullhomotopic_inclusion
---
## Statement

Let $x$ be a nonisolated point of a
[totally separated](../properties/totally-separated.md) space $X$.
For any neighbourhood $U$ of $x$ in the
[extension by two isolated points](../operators/two-open-points.md)
$E_2(X)$, the inclusion $U\to E_2(X)$ is not nullhomotopic.

## Proof

The neighbourhood contains both new points and a point
$y\in X$ distinct from $x$. A clopen set in $X$ separates
$x$ from $y$. The resulting
[pseudocircle retract](two-open-points-pseudocircle.md)
lies in $U$. Its identity map therefore factors through the
inclusion of $U$. A nullhomotopy would contract the pseudocircle,
contradicting its
[infinite fundamental group](../spaces/pseudocircle/finite-fundamental-group.md).
$\blacksquare$
