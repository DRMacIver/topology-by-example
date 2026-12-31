---
name: Compactness from finite covers by compact closures
kind: implication
hypotheses: [quasi-h-closed, locally-relatively-compact]
conclusion: compact
status: lean
lean: TopologyByExample.QuasiHClosedSpace.compact_of_local
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[quasi-H-closed](../properties/quasi-h-closed.md) space is
[compact](../properties/compact.md).

## Proof

Cover the space by open sets with compact closure. By quasi-H-closedness
there are finitely many of these sets whose closures cover the space.
The space is therefore a finite union of compact sets, hence compact.
$\blacksquare$
