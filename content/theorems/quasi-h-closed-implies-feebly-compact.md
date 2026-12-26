---
name: Quasi-H-closed spaces are feebly compact
kind: implication
hypotheses: [quasi-h-closed]
conclusion: feebly-compact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.of_quasiHClosed
---
## Statement

Every [quasi-H-closed](../properties/quasi-h-closed.md) space is
[feebly compact](../properties/feebly-compact.md).

## Proof

Every open cover has a [finite subfamily with dense union](quasi-h-closed-dense-union.md).
Applying this to countable open covers gives the
[countable cover criterion](feebly-compact-countable-covers.md) for feeble compactness. $\blacksquare$
