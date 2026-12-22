---
name: Introducing cuts at both tips of a thickened paired extension
kind: general
concerns:
  properties: [artinian, t0, has-cut-point, has-closed-point, dim-at-most-one,
    collectionwise-hausdorff, extremally-disconnected, fixed-point-property,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.TipProduct.Properties.insert
---
## Statement

In the [thickened paired extension](artinian-thickened-pairs.md)
place a new predecessor below each of the two closed points,
comparable to that point alone. The resulting space has precisely
its closed points as cut points. It retains the cardinality and
all [chain attachment invariants](artinian-chain-attachment-invariants.md)
of the original thickening. It still has dimension at most one
and fails collectionwise Hausdorffness and extremal disconnectedness.

## Proof

The [predecessor construction](chain-attachment-closed-predecessors.md)
preserves dimension and the closed points, and all original
isolated points have a distinct nonclosed specialisation. This
makes the old space invariant under every homeomorphism, so the
[chain attachment theorem](artinian-chain-attachment-invariants.md)
applies. Removing a closed point separates its new predecessor
from the rest. Any other deletion leaves a connected part of the
old space, with each remaining predecessor joined to its tip.

The closed tips still have a common predecessor. The closure of a
new singleton consists of it and its tip. This closure cannot be
open, since its intersection with the old space would make the
tip isolated there. $\blacksquare$
