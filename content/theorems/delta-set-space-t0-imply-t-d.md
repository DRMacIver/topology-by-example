---
name: "$T_0$ $\\Delta$-spaces are $T_D$"
kind: implication
hypotheses: [delta-set-space, t0]
conclusion: t-d
status: lean
lean: TopologyByExample.DeltaSetSpace.tD
---
## Statement

Every [$T_0$](../properties/t0.md) [$\Delta$-space](../properties/delta-set-space.md) is
[$T_D$](../properties/t-d.md).

## Proof

Fix $x$ and write $S=\overline{\{x\}}$, which is
[finite](delta-set-space-finite-closures.md).
For each $y\in S\setminus\{x\}$ we have $x\notin\overline{\{y\}}$
by $T_0$. The union of these finitely many closed sets is
$S\setminus\{x\}$, so $\{x\}$ is open in the closed set $S$. $\blacksquare$
