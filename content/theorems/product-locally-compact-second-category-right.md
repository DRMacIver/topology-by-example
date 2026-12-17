---
name: A nonempty locally compact Hausdorff right factor preserves second category
kind: transfer
operator: product
clauses:
  - [~arg2.locally-compact, ~arg2.t2, ~arg1.second-category, result.second-category]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.not_isMeagre_univ_prod_of_locallyCompact_right
lean_proof: "fun h k ↦ @TopologyByExample.not_isMeagre_univ_prod_of_locallyCompact_right X Y _ _ _ h k"
---
## Statement

If $X$ is [of second category](../properties/second-category.md) and $Y$
is nonempty, [locally compact](../properties/locally-compact.md) and
[Hausdorff](../properties/t2.md), then $X\times Y$ is of second category.

## Proof

The [result for a locally compact left factor](product-locally-compact-second-category-left.md)
gives second category for $Y\times X$. The homeomorphism $(y,x)\mapsto(x,y)$
takes nowhere dense sets to nowhere dense sets in both directions, so
$X\times Y$ too is of second category. $\blacksquare$
