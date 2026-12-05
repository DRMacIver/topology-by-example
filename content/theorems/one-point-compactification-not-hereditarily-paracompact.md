---
name: The one-point compactification of a non-paracompact space is not hereditarily paracompact
kind: transfer
operator: one-point-compactification
clauses:
  - [arg1.paracompact, ~result.hereditarily-paracompact]
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_not_hereditarilyParacompact_of_not_paracompact
lean_proof: "fun hHP ↦ Classical.byContradiction fun hP ↦ TopologyByExample.CompactHausdorff.onePoint_not_hereditarilyParacompact_of_not_paracompact hP hHP"
---
## Statement

If $X$ is not [paracompact](../properties/paracompact.md), then its one-point compactification
$X^*$ is not [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

The canonical inclusion $X \hookrightarrow X^*$ is an open embedding, so $X$ is homeomorphic to a
subspace of $X^*$. If $X^*$ were hereditarily paracompact, then $X$ would be paracompact.
$\blacksquare$
