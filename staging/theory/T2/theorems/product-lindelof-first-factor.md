---
name: If a product is Lindelöf and its second factor is nonempty, its first factor is Lindelöf
kind: transfer
operator: product
clauses:
  - [~result.lindelof, arg1.lindelof]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.lindelofSpace_of_prod_left
lean_proof: "fun _ ↦ TopologyByExample.lindelofSpace_of_prod_left (Y := Y)"
---
## Statement

If $X \times Y$ is [Lindelöf](../properties/lindelof.md) and $Y$ is nonempty, then $X$ is Lindelöf.

## Proof

Since $Y$ is nonempty, the projection $\pi \colon X \times Y \to X$ is a continuous surjection. Let $\{U_i\}$ be an open cover of $X$. The open sets $\pi^{-1}(U_i)$ cover $X \times Y$, so countably many of them, $\pi^{-1}(U_{i_1}), \pi^{-1}(U_{i_2}), \dots$, do. As $\pi$ is surjective, every point of $X$ is $\pi(p)$ for some $p$, which lies in some $\pi^{-1}(U_{i_n})$; so the sets $U_{i_n}$ cover $X$. $\blacksquare$

The hypothesis that $Y$ is nonempty is needed: $X \times \emptyset$ is empty, and so Lindelöf, whatever $X$ is.
