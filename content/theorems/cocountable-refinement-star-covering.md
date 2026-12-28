---
name: Star covering properties before and after countable deletions
kind: transfer
operator: cocountable-refinement
clauses:
  - [~result.star-compact, arg1.star-compact]
  - [~result.star-lindelof, arg1.star-lindelof]
  - [~result.strongly-star-compact, arg1.strongly-star-compact]
  - [~result.strongly-star-lindelof, arg1.strongly-star-lindelof]
status: lean
lean: TopologyByExample.CocountableRefinement.of_familyStar
lean_proof: >-
  ⟨TopologyByExample.CocountableRefinement.of_familyStar,
  TopologyByExample.CocountableRefinement.of_familyStar,
  TopologyByExample.CocountableRefinement.of_pointStar,
  TopologyByExample.CocountableRefinement.of_pointStar⟩
---
## Statement

If the [cocountable refinement](../operators/cocountable-refinement.md)
of $X$ is [star-compact](../properties/star-compact.md),
[star-Lindelöf](../properties/star-lindelof.md),
[strongly star-compact](../properties/strongly-star-compact.md) or
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md),
then $X$ has the corresponding property.

## Proof

Any open cover of $X$ remains an open cover of the refinement.
The star of a chosen set of points or union of cover members
depends only on the sets themselves. Thus a selection made in the
refinement still works in $X$. $\blacksquare$
