---
name: Isolated points near a compact set of countable character
kind: general
concerns:
  properties: [submaximal, has-compact-set-of-countable-character, has-isolated-point]
status: lean
lean: TopologyByExample.SubmaximalSpace.isolated_near_compact
---
## Statement

Let $K$ be a [compact set of countable character](../properties/has-compact-set-of-countable-character.md)
in a [submaximal](../properties/submaximal.md) space. Every open
set meeting $K$ contains an [isolated point](../properties/has-isolated-point.md)
of the space.

## Proof

Suppose $U$ is open, meets $K$ and contains no isolated point.
Then $K\cap U$ is [finite](submaximal-compact-nonisolated.md)
and each point of $U$ is [closed](submaximal-implies-t-half.md).

Choose a decreasing open outer base $(B_n)$ for $K$. Each
$B_n\cap U$ contains some $y_n$ outside $K$. Otherwise this
intersection would be a nonempty finite open set of closed
points, so deleting all but one would give an isolated point.

Now $K\cup\{y_n:n\in\mathbb N\}$ is compact. From an open cover
take finitely many members covering $K$. Their union contains
some $B_n$ and so covers all but finitely many terms of the
sequence. Thus the set of the $y_n$ is again finite, and is closed
since its points are closed. Its complement is an open neighbourhood
of $K$ containing none of the $y_n$, a contradiction. $\blacksquare$
