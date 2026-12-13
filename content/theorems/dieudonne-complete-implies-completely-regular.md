---
name: Dieudonné complete spaces are completely regular
kind: implication
hypotheses: [dieudonne-complete]
conclusion: completely-regular
status: lean
lean: TopologyByExample.completelyRegular_of_dieudonneComplete
---
## Statement

Dieudonné complete spaces are completely regular.

## Proof

The topology of a uniform space is induced by a family of pseudometrics.
For a point $x$ in an open set $U$, take the maximum $d$ of finitely
many rescaled generating pseudometrics so the unit ball about $x$
lies in $U$. Then $y\mapsto\min\{1,d(x,y)\}$ is continuous, vanishes
at $x$ and equals one off $U$. $\blacksquare$
