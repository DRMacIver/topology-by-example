---
name: Nodec almost P-spaces are well-filtered
kind: implication
hypotheses: [nodec, almost-p-space]
conclusion: well-filtered
status: lean
lean: TopologyByExample.NodecSpace.wellFiltered_of_almostP
---
## Statement

Every [nodec](../properties/nodec.md)
[almost P-space](../properties/almost-p-space.md) is
[well-filtered](../properties/well-filtered.md).

## Proof

Each compact set contains
[only finitely many points whose singletons are nowhere dense](nodec-almost-p-space-compact-nowhere-dense-singletons.md).
This [suffices for well-filteredness](finite-nowhere-dense-singletons-imply-well-filtered.md).
$\blacksquare$
