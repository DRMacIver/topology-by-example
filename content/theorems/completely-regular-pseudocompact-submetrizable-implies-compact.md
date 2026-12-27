---
name: Completely regular pseudocompact submetrizable spaces are compact
kind: implication
hypotheses: [completely-regular, pseudocompact, submetrizable]
conclusion: compact
status: lean
lean: TopologyByExample.RegularDiagonals.compact_of_submetrizable
---
## Statement

Every [completely regular](../properties/completely-regular.md)
[pseudocompact](../properties/pseudocompact.md)
[submetrizable](../properties/submetrizable.md) space is
[compact](../properties/compact.md).

## Proof

A coarser metric topology gives a
[regular $G_\delta$-diagonal](submetrizable-implies-regular-gdelta-diagonal.md).
The space is feebly compact by the
[locally finite open family criterion](pseudocompact-locally-finite-open.md).
Apply [McArthur’s theorem](regular-diagonal-compact.md). $\blacksquare$
