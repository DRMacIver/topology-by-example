---
name: Compact
aliases: [quasi-compact]
role: secondary
cross_ids:
  steen-seebach: compact
  pi-base: P000016
  mathlib: CompactSpace
lean: CompactSpace X
references:
  - {source: engelking, locator: "Section 3.1", note: "includes the Hausdorff property in the definition of a compact space"}
---
## Definition

A space $X$ is **compact** if every open cover of $X$ has a finite subcover.

Equivalently, every family of closed sets with the finite intersection property
(each finite subfamily has nonempty intersection, the intersection of the empty
subfamily being $X$) has nonempty intersection. Indeed, the complements of a family of closed sets
with empty intersection form an open cover, and a finite subcover corresponds
to a finite subfamily with empty intersection.

## Conventions

- Some authors additionally require a compact space to be Hausdorff, and call
  the property defined here "quasi-compact".
