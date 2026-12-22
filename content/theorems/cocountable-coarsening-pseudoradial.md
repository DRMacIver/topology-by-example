---
name: Cocountable coarsenings of metrizable spaces are pseudoradial
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.metrizable, result.pseudoradial]
status: lean
lean: TopologyByExample.CocountableAt.pseudo
lean_proof: "fun h ↦ by let := h; exact (TopologyByExample.CocountableAt.pseudo (p := Classical.choice))"
---
## Statement

The [cocountable coarsening](../operators/cocountable-coarsening.md) $\mathcal{C}(X)$ of a [metrizable](../properties/metrizable.md) space $X$
is [pseudoradial](../properties/pseudoradial.md).

## Proof

If $X$ is empty, so is $\mathcal{C}(X)$, and there is nothing to prove. Otherwise let $p$ be the chosen point.
Let $A$ contain the limits in $\mathcal{C}(X)$ of all transfinite sequences of its points.
Sequences converging in $X$ converge in $\mathcal{C}(X)$, so $A$ is closed in the metrizable space $X$.
If $p\in A$ or $A$ is countable, then $A$ is closed
in $\mathcal{C}(X)$.

Otherwise take an injective sequence $(a_\alpha)_{\alpha<\omega_1}$ in $A$.
Each neighbourhood of $p$ omits only countably many points of $X$. The indices of the
omitted terms are bounded below $\omega_1$, so the sequence converges to $p$.
This puts $p$ in $A$, a contradiction. $\blacksquare$
