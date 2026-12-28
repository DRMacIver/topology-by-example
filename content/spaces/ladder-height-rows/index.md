---
name: Rows with ladder height thresholds
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LadderHeights.Point
  module: TopologyByExample.Spaces.LadderHeights
forms:
  subject: the space of rows with ladder height thresholds
---
## Definition

The points are pairs $(r,h)$ of countable ordinals, the row and the
height. A *ladder* at $\delta<\omega_1$ is an infinite set of ordinals
below $\delta$ with only finitely many members at or below each
$\beta<\delta$. Choose one ladder $L_\delta$ at each $\delta$
where such a ladder exists, and put $L_\delta=\varnothing$ elsewhere.
Define
$$
C_\delta=\{(r,h): r\in L_\delta,\ \delta\le h\}.
$$

A set $U$ is open if it satisfies the following conditions.

* Within each row, $U$ contains all points below each of its points.
* For each $x\in U$, the complement of $U$ can be covered by finitely
  many rows and finitely many sets $C_\delta$ missing $x$.
  The rows may include the row of $x$.

These conditions persist under arbitrary unions and finite intersections.
Each $C_\delta$ is closed. Distinct ladders meet in only finitely many
rows since one lies entirely below the index of the other.

## Description

The space is a [$W$-space](w-space.md) with
[no infinite discrete subspace](no-infinite-discrete-subspace.md), and
[no nonempty compact subset has countable character](has-compact-set-of-countable-character.md).
