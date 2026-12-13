---
name: A product of a non-totally-disconnected space with an uncountable space has no countable dispersion set
kind: transfer
operator: product
clauses:
  - [arg1.totally-disconnected, arg2.countable, ~result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_right
lean_proof: "fun h ↦ Classical.byContradiction fun h' ↦ TopologyByExample.SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_right (not_or.mp h').1 (not_or.mp h').2 h"
---
## Statement

If $X$ is not [totally disconnected](../properties/totally-disconnected.md) and $Y$ is not [countable](../properties/countable.md), then $X \times Y$ does not [have a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Swap the two factors and apply the symmetric result for $Y \times X$. $\blacksquare$
