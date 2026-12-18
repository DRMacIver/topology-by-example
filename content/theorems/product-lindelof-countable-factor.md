---
name: The product of a Lindelöf space and a countable space is Lindelöf
kind: transfer
operator: product
clauses:
  - [~arg1.lindelof, ~arg2.countable, result.lindelof]
  - [~arg2.lindelof, ~arg1.countable, result.lindelof]
status: lean
lean: TopologyByExample.lindelof_prod_countable
lean_proof: |
  ⟨fun _ _ ↦ TopologyByExample.lindelof_prod_countable,
   fun _ _ ↦ (TopologyByExample.Homeomorph.lindelofSpace_iff
     (Homeomorph.prodComm X Y)).mpr TopologyByExample.lindelof_prod_countable⟩
---
## Statement

If $X$ is Lindelöf and $Y$ is countable, then $X\times Y$ is Lindelöf.

## Proof

The slices $X\times\{y\}$ are Lindelöf as continuous images of $X$.
Choosing a countable subcover on each slice gives a countable subcover
of the product. $\blacksquare$
