---
name: Lindelöf feebly compact spaces are quasi-H-closed
kind: implication
hypotheses: [lindelof, feebly-compact]
conclusion: quasi-h-closed
status: lean
lean: TopologyByExample.FeeblyCompactSpace.quasiHClosed
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [feebly compact](../properties/feebly-compact.md)
space is [quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Choose a countable subcover of an arbitrary open cover.
The [countable cover criterion](feebly-compact-countable-covers.md) gives a finite
subfamily of this subcover with dense union.
This [suffices](quasi-h-closed-dense-union.md) for quasi-H-closedness. $\blacksquare$
