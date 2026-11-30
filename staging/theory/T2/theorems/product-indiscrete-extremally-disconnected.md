---
name: A product with a nonempty indiscrete second factor is extremally disconnected iff the first factor is
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.extremally-disconnected, result.extremally-disconnected]
  - [~arg2.indiscrete, ~result.extremally-disconnected, arg1.extremally-disconnected]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.extremallyDisconnected_prod_iff_of_indiscreteTopology
lean_proof: "⟨fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_indiscreteTopology.1⟩"
---
## Statement

If $Y$ is [indiscrete](../properties/indiscrete.md) and nonempty, then $X \times Y$ is [extremally disconnected](../properties/extremally-disconnected.md) if and only if $X$ is.

## Proof

By [the description of the open sets of such a product](product-indiscrete-factor-open-sets.md), the open sets of $X \times Y$ are the sets $U \times Y$ with $U$ open in $X$, and the closure of $U \times Y$ is $\overline{U} \times Y$.

*If $X$ is extremally disconnected.* Let $U \times Y$ be open in $X \times Y$, with $U$ open in $X$. Then $\overline{U}$ is open in $X$, so the closure $\overline{U} \times Y$ of $U \times Y$ is open.

*If $X \times Y$ is extremally disconnected.* Let $U$ be open in $X$. The closure $\overline{U} \times Y$ of the open set $U \times Y$ is open, so it equals $V \times Y$ for some open $V \subseteq X$. Since $Y$ is nonempty, $\overline{U} = V$, which is open. $\blacksquare$

The first direction holds for empty $Y$ as well; the second needs $Y$ nonempty, since $X \times \emptyset$ is empty, and so extremally disconnected, whatever $X$ is.
