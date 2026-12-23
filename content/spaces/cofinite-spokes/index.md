---
name: Cofinite spokes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteSpokes.Space
  module: TopologyByExample.Spaces.CofiniteSpokes
forms:
  subject: the space of cofinite spokes
---
## Definition

Take a point $p$ and countably many disjoint rows
$$
R_i=\{y_i\}\cup\{z_{i,n}:n\in\mathbb N\},\qquad i\in\mathbb N.
$$
Call $p$ the tip and $y_i$ the marked point of row $i$. Write
$D=\{p\}\cup\{z_{i,n}:i,n\in\mathbb N\}$.

A set $U$ is open when it contains all but finitely many points of
every row it meets and, if $p\in U$, the set $D\setminus U$ is finite.
These conditions are preserved by arbitrary unions and finite
intersections. Each row is open with the cofinite topology. The sets
obtained from $D$ by deleting finitely many points other than $p$ form
a neighbourhood basis at $p$.

## Description

The tip has a [basis of compact neighbourhoods](locally-compact.md).
Yet each neighbourhood of the tip is dense in the
[noncompact space](compact.md), so the space fails
[local relative compactness](locally-relatively-compact.md).
