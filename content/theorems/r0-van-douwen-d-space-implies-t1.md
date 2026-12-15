---
name: 'Every $R_0$ D-space is $T_1$'
kind: implication
hypotheses: [r0, van-douwen-d-space]
conclusion: t1
status: lean
lean: TopologyByExample.ForbiddenTriples.k12_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k12_1 _ _ inferInstance h2)"
---
## Statement

Every $R_0$ D-space is $T_1$.

## Proof

Fix a point $x$. Assign the whole space to points in $\overline{\{x\}}$ and the complement of this
closure to all other points. A closed discrete kernel must meet the closure to cover $x$. Any such
kernel point $y$ is closed in the kernel and hence in the space. By [$R_0$](../properties/r0.md),
$x\in\overline{\{y\}}$, so $x=y$ is closed. $\blacksquare$
