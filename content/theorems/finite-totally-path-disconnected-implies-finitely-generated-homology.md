---
name: Finite totally path disconnected spaces have finitely generated total homology
kind: implication
hypotheses: [finite, totally-path-disconnected]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.finitelyGeneratedHomologySpace
---
## Statement

Every finite [totally path disconnected](../properties/totally-path-disconnected.md)
space has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

By the [singular chain calculation](totally-path-disconnected-implies-trivial-first-homology.md),
all positive integral homology groups vanish. In degree zero the classes of the
points form a finite basis, so the homology is finitely generated in every
degree and vanishes from degree $1$ onwards. $\blacksquare$
