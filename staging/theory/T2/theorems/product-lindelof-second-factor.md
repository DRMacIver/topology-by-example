---
name: If a product is Lindelöf and its first factor is nonempty, its second factor is Lindelöf
kind: transfer
operator: product
clauses:
  - [~result.lindelof, arg2.lindelof]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.lindelofSpace_of_prod_right
lean_proof: "fun _ ↦ TopologyByExample.lindelofSpace_of_prod_right (X := X)"
---
## Statement

If $X \times Y$ is [Lindelöf](../properties/lindelof.md) and $X$ is nonempty, then $Y$ is Lindelöf.

## Proof

Since $X$ is nonempty, the projection $\pi \colon X \times Y \to Y$ is a continuous surjection. Let $\{V_i\}$ be an open cover of $Y$. The open sets $\pi^{-1}(V_i)$ cover $X \times Y$, so countably many of them, $\pi^{-1}(V_{i_1}), \pi^{-1}(V_{i_2}), \dots$, do. As $\pi$ is surjective, every point of $Y$ is $\pi(p)$ for some $p$, which lies in some $\pi^{-1}(V_{i_n})$; so the sets $V_{i_n}$ cover $Y$. $\blacksquare$

The hypothesis that $X$ is nonempty is needed: $\emptyset \times Y$ is empty, and so Lindelöf, whatever $Y$ is.
