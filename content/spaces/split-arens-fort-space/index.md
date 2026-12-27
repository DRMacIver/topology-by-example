---
name: Arens–Fort space with a second limit point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitArensFort.Space
  module: TopologyByExample.Spaces.SplitArensFort
forms:
  subject: the Arens–Fort space with a second limit point
---
## Definition

Adjoin two points $p,q$ to the discrete set $D=\mathbb N\times\mathbb N$.
Write $R_i=\{i\}\times\mathbb N$ for its rows. A subset $U$ is open
when it satisfies both of the following conditions.

- If $p\in U$, then $U$ contains all but finitely many points of $R_i$
  for all but finitely many $i$.
- If $q\in U$, then $U$ contains every point of $R_i$ for all but
  finitely many $i$.

These conditions persist under arbitrary unions and finite intersections.
Deleting $q$ gives the [Arens–Fort space](../arens-fort-space/index.md).
Identify $p$ with $(0,0)$ and shift the remaining points of row zero
by one place.

## Description

This [countable](countable.md) [T₁](t1.md) space is
[of countable type](countable-type.md). Yet the point $p$ is relatively
isolated on every compact set containing it and is not isolated in the
space. Hence the space [fails the $k_1$ condition](k1-space.md).
