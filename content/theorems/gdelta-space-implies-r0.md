---
name: Every $G_\delta$ space is R₀
kind: implication
hypotheses:
- gdelta-space
conclusion: r0
status: lean
lean: TopologyByExample.GDeltaSpace.r0
cross_ids:
  pi-base:
  - T000289
---
## Statement

Every $G_\delta$ space is R₀.

## Proof

If $y\in\overline{\{x\}}$, every open set containing $y$ contains $x$. The same holds for intersections of open sets, in particular for $\overline{\{y\}}$. Thus $x\in\overline{\{y\}}$. $\blacksquare$
