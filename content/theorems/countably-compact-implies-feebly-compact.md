---
name: Countably compact spaces are feebly compact
kind: implication
hypotheses: [countably-compact]
conclusion: feebly-compact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.of_countablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) space is
[feebly compact](../properties/feebly-compact.md).

## Proof

Every countable open cover has a finite subcover, so it has a finite subfamily with dense union.
The [countable cover criterion](feebly-compact-countable-covers.md) gives feeble compactness. $\blacksquare$
