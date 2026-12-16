---
name: 'Every developable $T_0$ space has a $G_\delta$-diagonal'
kind: implication
hypotheses: [developable, t0]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.Develop.diagonal
cross_ids:
  pi-base: [T000719]
---
## Statement

Every developable $T_0$ space has a $G_\delta$-diagonal.

## Proof

For each cover $\mathcal U_n$ in a development, the open set
$\bigcup_{U\in\mathcal U_n} U\times U$ contains the diagonal. For distinct
$x,y$, choose an open set containing one and missing the other. At some
level the star of the first point lies in this open set. No member of that
cover contains both points, so the intersection of the open sets in the
square is exactly the diagonal. $\blacksquare$
