---
name: Reflecting Lindelöfness of a countable power
kind: transfer
operator: cocountable-refinement
clauses:
  - [~result.powerfully-lindelof, arg1.powerfully-lindelof]
status: lean
lean: TopologyByExample.CocountableRefinement.powerfully
---
## Statement

If the [cocountable refinement](../operators/cocountable-refinement.md)
of $X$ is [powerfully Lindelöf](../properties/powerfully-lindelof.md),
then so is $X$.

## Proof

Apply the continuous identity to each factor in the countable power.
This exhibits $X^{\mathbb N}$ as a continuous image of a Lindelöf
space. $\blacksquare$
