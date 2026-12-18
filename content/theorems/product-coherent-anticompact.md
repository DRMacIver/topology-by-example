---
name: Coherence of products with an anticompact factor
kind: transfer
operator: product
clauses:
  - [~arg1.coherent, ~arg2.anticompact, result.coherent]
  - [~arg1.anticompact, ~arg2.coherent, result.coherent]
status: lean
lean: TopologyByExample.coherentSpace_prod_of_anticompact_right
lean_proof: >-
  ⟨fun hc ha ↦ @TopologyByExample.coherentSpace_prod_of_anticompact_right X Y _ _ hc ha,
  fun ha hc ↦ @TopologyByExample.coherentSpace_prod_of_anticompact_left X Y _ _ ha hc⟩
---
## Statement

If one factor is [coherent](../properties/coherent.md) and the other
is [anticompact](../properties/anticompact.md), their product is coherent.

## Proof

Let $X$ be coherent and $Y$ anticompact. For a compact saturated set
$K\subseteq X\times Y$ and $y\in Y$, put $K_y=\{x:(x,y)\in K\}$.
This set is saturated, since it is the inverse image of an intersection
of open sets under $x\mapsto(x,y)$. It is also compact, since
$$
K_y=\pi_X\bigl(K\cap (X\times\overline{\{y\}})\bigr).
$$
Indeed, if $(x,z)\in K$ and $z\in\overline{\{y\}}$, every open
neighbourhood of $(x,z)$ contains $(x,y)$, so saturation gives
$(x,y)\in K$. The reverse inclusion follows by taking $z=y$.

The projection $\pi_Y(K)$ is compact and hence finite. For another
compact saturated set $L$, the intersection $K\cap L$ is therefore the
finite union of $(K_y\cap L_y)\times\{y\}$ over $y\in\pi_Y(K)$.
Each term is compact by coherence of $X$. $\blacksquare$
