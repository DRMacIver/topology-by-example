---
name: Complete normality under attachment of predecessor chains
kind: general
concerns:
  properties: [artinian, completely-normal, has-closed-point, has-cut-point]
status: lean
lean: TopologyByExample.ChainAttachment.completelyNormal_iff
---
## Statement

Make finitely many [chain attachments](artinian-chain-attachments.md)
to an [Artinian space](../properties/artinian.md), with the entire
length of each chain below its mark. The extension is
[completely normal](../properties/completely-normal.md) exactly
when the original space is.

In particular the construction
[making every closed point a cut point](artinian-chains-below-all-closed-points.md)
also preserves and reflects complete normality.

## Proof

Both spaces are [Alexandrov](artinian-implies-alexandrov.md).
Use the [criterion by point closures](alexandrov-completely-normal-point-closures.md).
The closure of each original point is unchanged. The closure of a
new point consists of the rest of its chain, including that point,
followed by the closure of its mark. Thus the specialisation relation
is total on all point closures in the extension precisely when it is
total on the original ones. $\blacksquare$
