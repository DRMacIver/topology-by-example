---
name: Finite lower Vietoris hyperspaces preserve metacompactness
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.metacompact, result.metacompact]
status: lean
lean: TopologyByExample.FiniteLower.metacompact
lean_proof: 'fun h ↦ @TopologyByExample.FiniteLower.metacompact X _ h'
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of a [metacompact](../properties/metacompact.md) space is metacompact.

## Proof

Pull an open cover of $\mathcal F_-(X)$ back to $X$ by the
[singleton map](finite-lower-frechet-urysohn.md) $s(x)=\{x\}$.
Take a point-finite open refinement $\mathcal V$ of this cover of $X$.

The sets $H(V)$ for $V\in\mathcal V$ cover the hyperspace because each
of its members contains at least one point. If $V\subseteq s^{-1}(U)$
for an original cover member $U$, then $U$ contains every singleton
from $V$. By upward closure $H(V)\subseteq U$. Finally, a finite set
$A$ lies in $H(V)$ only if $V$ contains one of its finitely many points,
and each belongs to just finitely many members of $\mathcal V$.
Thus the refinement is point-finite. $\blacksquare$
