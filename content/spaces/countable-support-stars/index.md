---
name: Countable support stars
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CountableSupportStars.Space
  module: TopologyByExample.Spaces.CountableSupportStars
forms:
  subject: the space of countable support stars
---
## Definition

Take one point $d_t$ for each $t\in\mathbb R$, one point $p_S$ for
each countable $S\subseteq\mathbb R$, and a further point $q$, all
distinct. A set $U$ is open if it satisfies two conditions.

* If $p_S\in U$, then $U$ contains $d_0$ and every $d_t$ with $t\in S$.
* If $q\in U$, then $U$ contains all but countably many of the $d_t$.

These conditions are preserved by arbitrary unions and finite
intersections. In particular the points $d_t$ are isolated.

## Description

The points $p_S$ ensure [compact-boundedness](compact-bounded.md).
Together with $q$ they give [strong star-compactness](strongly-star-compact.md).
The point $q$ is isolated on each compact subspace containing it, so
the space [fails to be a $k_1$-space](k1-space.md).
