---
name: Non-subsingleton connected CW-complexes with finite torsion-free fundamental group are simply connected
kind: implication
hypotheses:
- cw-complex
- connected
- finite-fundamental-group
- torsion-free-fundamental-group
- ~subsingleton
conclusion: simply-connected
status: lean
lean: TopologyByExample.CWComplexes.cw_connected_finite_torsionFree_not_subsingleton_simplyConnected
---
## Statement

Every [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) with more than one point whose fundamental group is both [finite](../properties/finite-fundamental-group.md) and [torsion-free](../properties/torsion-free-fundamental-group.md) is [simply connected](../properties/simply-connected.md).

## Proof

A connected CW-complex with more than one point is nonempty and locally path-connected, hence path-connected. Every element of its finite fundamental group has finite order and must be trivial by torsion-freeness, so the space is simply connected. $\blacksquare$
