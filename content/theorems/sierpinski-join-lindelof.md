---
name: A Sierpiński join is Lindelöf when the upper summand is nonempty and Lindelöf
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
clauses:
- - ~arg1.lindelof
  - result.lindelof
status: lean
lean: TopologyByExample.SierpinskiJoin.lindelofSpace_of_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.lindelofSpace_of_left"
---
## Statement

If $X$ is nonempty and [Lindelöf](../properties/lindelof.md), then $X \triangleleft Y$ is Lindelöf.

## Proof

Pick $x_0 \in X$. The subspace $X$ is Lindelöf and the subset $\{x_0\} \cup Y$ is compact, hence Lindelöf, so their union $X \triangleleft Y$ is Lindelöf. $\blacksquare$
