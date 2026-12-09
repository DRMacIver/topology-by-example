---
name: Nonempty path-connected spaces with finite torsion-free fundamental group are simply connected
kind: implication
hypotheses:
- path-connected
- finite-fundamental-group
- torsion-free-fundamental-group
conditions:
- nonempty
conclusion: simply-connected
status: lean
lean: TopologyByExample.CWComplexes.pathPreconnected_nonempty_finite_torsionFree_simplyConnected
---
## Statement

Every nonempty [path-connected](../properties/path-connected.md) space whose fundamental group is both [finite](../properties/finite-fundamental-group.md) and [torsion-free](../properties/torsion-free-fundamental-group.md) is [simply connected](../properties/simply-connected.md).

## Proof

In a finite group every element has positive finite order; torsion-freeness forces every element of $\pi_1(X, x)$ to be the identity, so every loop is nullhomotopic. Together with nonempty path-connectedness this yields simple connectedness. $\blacksquare$
