---
name: Locally Hausdorff spaces are T₁
kind: implication
hypotheses: [locally-hausdorff]
conclusion: t1
status: lean
lean: TopologyByExample.LocallyHausdorffSpace.t1
---
## Statement

Locally Hausdorff spaces are T₁.

## Proof

For distinct points $x,y$ take a Hausdorff neighbourhood $U$ of $x$.
The set $U \setminus \{y\}$ is open in $U$ because singletons are closed
in Hausdorff spaces. It is therefore a neighbourhood of $x$ in the whole
space missing $y$. $\blacksquare$
