---
name: The product of a Lindelöf space and a compact space is Lindelöf
kind: transfer
operator: product
clauses:
  - [~arg1.lindelof, ~arg2.compact, result.lindelof]
  - [~arg1.compact, ~arg2.lindelof, result.lindelof]
status: lean
lean: TopologyByExample.lindelofSpace_prod_of_compactSpace
lean_proof: "⟨fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace, fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace_left⟩"
---
## Statement

If $X$ is [Lindelöf](../properties/lindelof.md) and $Y$ is [compact](../properties/compact.md), then $X \times Y$ and $Y \times X$ are Lindelöf.

## Proof

Let $\mathcal{W}$ be an open cover of $X \times Y$.

*Step 1: tubes.* Fix $x \in X$. The set $\{x\} \times Y$ is homeomorphic to $Y$, so it is compact, and finitely many members $W_1, \dots, W_k$ of $\mathcal{W}$ cover it. Their union $W$ is open. For each $y \in Y$ choose an open box $A_y \times B_y \subseteq W$ containing $(x, y)$. Finitely many of the sets $B_y$, say $B_{y_1}, \dots, B_{y_m}$, cover the compact space $Y$. Let $U_x = A_{y_1} \cap \dots \cap A_{y_m}$ (all of $X$ if $m = 0$, which happens only when $Y$ is empty). Then $U_x$ is an open set containing $x$, and $U_x \times Y \subseteq \bigcup_j A_{y_j} \times B_{y_j} \subseteq W$. So the *tube* $U_x \times Y$ is covered by finitely many members of $\mathcal{W}$.

*Step 2: countably many tubes.* The sets $U_x$, $x \in X$, form an open cover of the Lindelöf space $X$, so countably many of them, $U_{x_1}, U_{x_2}, \dots$, cover $X$. Then the tubes $U_{x_n} \times Y$ cover $X \times Y$, and each is covered by finitely many members of $\mathcal{W}$. Together these are countably many members of $\mathcal{W}$ covering $X \times Y$.

So $X \times Y$ is Lindelöf. The map $(y, x) \mapsto (x, y)$ is a homeomorphism of $Y \times X$ onto $X \times Y$, so $Y \times X$ is Lindelöf as well. $\blacksquare$
