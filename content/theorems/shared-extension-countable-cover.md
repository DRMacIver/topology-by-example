---
name: Countably metacompact shared extensions of countable spaces
kind: transfer
operator: shared-extension
clauses:
  - [~arg1.countable, ~result.countably-metacompact, arg1.compact]
status: lean
lean: TopologyByExample.SharedExtension.not_countablyMetacompact
lean_proof: >-
  fun h hm ↦ by let := h; exact Classical.byContradiction fun hn ↦
      TopologyByExample.SharedExtension.not_countablyMetacompact hn hm
---
## Statement

If $X$ is countable and its [shared extension](../operators/shared-extension.md)
is countably metacompact, then $X$ is compact.

## Proof

Assume $X$ is nonempty. Given an open cover of $X$, choose one member
$U_x$ containing each $x$. The sets $E(U_x)$ form a countable open cover
of the extension. Take a point-finite open refinement. Each member
meeting $X$ contains $h_0$, so only finitely many meet $X$. The
corresponding original cover members cover $X$. $\blacksquare$
