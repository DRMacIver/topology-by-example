---
name: Bihomogeneous spaces are R₀
kind: implication
hypotheses: [bihomogeneous]
conclusion: r0
status: lean
lean: TopologyByExample.BihomogeneousSpace.r0
---
## Statement

Every [bihomogeneous](../properties/bihomogeneous.md) space is [$R_0$](../properties/r0.md).

## Proof

Suppose $x\in\overline{\{y\}}$. A homeomorphism interchanging $x$
and $y$ then gives $y\in\overline{\{x\}}$. Thus specialisation is symmetric. $\blacksquare$
