---
name: A product with a nonempty indiscrete second factor is Lindelöf iff the first factor is
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.lindelof, result.lindelof]
  - [~arg2.indiscrete, ~result.lindelof, arg1.lindelof]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.lindelofSpace_prod_iff_of_indiscreteTopology
lean_proof: "⟨fun _ ↦ TopologyByExample.lindelofSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.lindelofSpace_prod_iff_of_indiscreteTopology.1⟩"
---
## Statement

If $Y$ is [indiscrete](../properties/indiscrete.md) and nonempty, then $X \times Y$ is [Lindelöf](../properties/lindelof.md) if and only if $X$ is.

## Proof

By [the description of the open sets of such a product](product-indiscrete-factor-open-sets.md), the open sets of $X \times Y$ are the sets $U \times Y$ with $U$ open in $X$. Since $Y$ is nonempty, a family $\{U_i\}$ of subsets of $X$ covers $X$ if and only if the family $\{U_i \times Y\}$ covers $X \times Y$.

*If $X$ is Lindelöf.* Let $\mathcal{W}$ be an open cover of $X \times Y$. Each member is $U_i \times Y$ with $U_i$ open in $X$, and the sets $U_i$ cover $X$. Countably many of them cover $X$, and the corresponding members of $\mathcal{W}$ cover $X \times Y$.

*If $X \times Y$ is Lindelöf.* Let $\{U_i\}$ be an open cover of $X$. The open sets $U_i \times Y$ cover $X \times Y$, so countably many of them do, and the corresponding sets $U_i$ cover $X$. $\blacksquare$

The first direction holds for empty $Y$ as well; the second needs $Y$ nonempty, since $X \times \emptyset$ is empty, and so Lindelöf, whatever $X$ is.
