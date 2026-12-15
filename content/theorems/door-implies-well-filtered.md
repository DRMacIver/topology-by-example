---
name: Door spaces are well-filtered
kind: implication
hypotheses: [door]
conclusion: well-filtered
status: lean
lean: TopologyByExample.DoorSpace.wellFiltered
---
## Statement

Every [door space](../properties/door.md) is
[well-filtered](../properties/well-filtered.md).

## Proof

Each compact subset contains [only finitely many nonisolated
points](door-compact-finite-nonisolated.md), which
[suffices for well-filteredness](well-filtered-finite-nonisolated-compacts.md). $\blacksquare$
