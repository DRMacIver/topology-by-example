---
name: Cofinite space with a sequence at each point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteWhiskers
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle08
forms:
  subject: the cofinite space with a sequence at each point
---
## Definition

Take a copy $C$ of the natural numbers and disjoint countably infinite
sets $D_n$ indexed by $n\in C$, all disjoint from $C$. A set $U$ is open
if for each $n\in U\cap C$ it contains all but finitely many points of
$C$ and all but finitely many points of $D_n$. The condition passes to
unions and finite intersections by the corresponding properties of
cofinite sets.

## Description

The isolated points of $D_n$ give a way to
[separate](semi-hausdorff.md) the point $n$ from the rest of $C$ by
regular open sets. The cofinite topology on $C$ obstructs
[well-filteredness](well-filtered.md).
