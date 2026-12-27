---
name: Locally finite families of open sets in feebly compact spaces
kind: general
concerns:
  properties: [feebly-compact]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.finite_nonempty
---
## Statement

In a [feebly compact](../properties/feebly-compact.md) space every locally finite
indexed family of open sets has only finitely many nonempty terms.

## Proof

Otherwise choose a sequence of distinct indices with nonempty terms.
Feeble compactness gives a point each of whose neighbourhoods meets infinitely many
of these terms, contradicting local finiteness of the original family. $\blacksquare$
