---
name: A local finiteness criterion for feeble compactness
kind: general
concerns:
  properties: [feebly-compact]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.iff_locallyFinite
---
## Statement

A space is [feebly compact](../properties/feebly-compact.md) if and only if every
locally finite sequence of open sets has only finitely many nonempty terms.

## Proof

*From feeble compactness to finiteness.* This is the
[local finiteness theorem](feebly-compact-locally-finite.md) for families indexed by $\mathbb N$.

*From finiteness to feeble compactness.* A sequence of nonempty open sets cannot be
locally finite. At a point witnessing this failure, every neighbourhood meets infinitely many terms. $\blacksquare$
