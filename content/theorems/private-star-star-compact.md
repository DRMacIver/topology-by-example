---
name: 'Every private star is star-compact'
kind: transfer
operator: private-star
clauses:
  - [result.star-compact]
status: lean
lean: TopologyByExample.StarCover.StarCompact.privateStar
---
## Statement

For every space $X$ the [private star](../operators/private-star.md)
$S(X)$ is [star-compact](../properties/star-compact.md).

## Proof

From any open cover choose a member $U$ containing the root $r$.
Every original point $x$ lies in a cover member $V$ containing both
leaves $x_0$ and $x_1$. Since $x_1\in U$, all of $V$ belongs to the star
of $U$. This star also contains $r$. $\blacksquare$
