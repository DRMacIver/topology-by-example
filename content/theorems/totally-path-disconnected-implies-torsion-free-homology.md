---
name: Totally path disconnected spaces have torsion-free homology
kind: implication
hypotheses: [totally-path-disconnected]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeHomologySpace
---
## Statement

Every [totally path disconnected](../properties/totally-path-disconnected.md) space has
[torsion-free homology](../properties/torsion-free-homology.md).

## Proof

By the [singular chain calculation](totally-path-disconnected-implies-trivial-first-homology.md),
the integral homology groups vanish in positive degrees and the group in degree
zero is the direct sum of one copy of $\mathbb{Z}$ for each point. Multiplication
by a positive integer is injective on every summand and hence on the direct sum.
$\blacksquare$
