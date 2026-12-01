---
name: A Lindelöf P-space times a Lindelöf space is Lindelöf
kind: transfer
status: lean
lean: TopologyByExample.PSpace.lindelofSpace_prod
references:
- source: misra-1972
  locator: Proposition 4.2(h); the proof only needs one factor to be a P-space
operator: product
clauses:
- - ~arg1.p-space
  - ~arg1.lindelof
  - ~arg2.lindelof
  - result.lindelof
lean_proof: fun _ _ _ ↦ TopologyByExample.PSpace.lindelofSpace_prod
---
## Statement

If $X$ is a Lindelöf P-space and $Y$ is Lindelöf, then $X\times Y$ is Lindelöf.

## Proof

Let $\mathcal W$ cover $X\times Y$ by open sets. For fixed $x$, choose for every $y\in Y$ an open box $U_y\times V_y$ containing $(x,y)$ and contained in a member of $\mathcal W$. Countably many of the $V_y$ cover $Y$. Their corresponding $U_y$ have an open intersection $U_x$ containing $x$, and $U_x\times Y$ is covered by countably many members of $\mathcal W$. Countably many $U_x$ cover $X$; their associated countable collections cover the product. If either factor is empty, the product is empty. $\blacksquare$
