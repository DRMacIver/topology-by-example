---
name: Simply connected spaces have torsion-free fundamental group
kind: implication
hypotheses:
- simply-connected
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.simplyConnected_torsionFreeFundamentalGroup
---
## Statement

Every [simply connected](../properties/simply-connected.md) space has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

At every basepoint $x$, the fundamental group $\pi_1(X, x)$ is trivial and therefore contains no nontrivial elements of finite order. $\blacksquare$
