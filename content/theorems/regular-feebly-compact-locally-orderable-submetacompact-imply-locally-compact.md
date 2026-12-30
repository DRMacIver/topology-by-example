---
name: Regular feebly compact locally orderable submetacompact spaces are locally compact
kind: implication
hypotheses: [regular, locally-orderable, submetacompact, feebly-compact]
conclusion: locally-compact
status: lean
lean: TopologyByExample.LabelledCylinders.locallyCompact_submeta
---
## Statement

Every [regular](../properties/regular.md),
[feebly compact](../properties/feebly-compact.md),
[locally orderable](../properties/locally-orderable.md),
[submetacompact](../properties/submetacompact.md) space is
[locally compact](../properties/locally-compact.md).

## Proof

Every point has a linearly orderable neighbourhood. In its subspace
topology it is Hausdorff and
[completely normal](linearly-orderable-implies-completely-normal.md),
hence [normal](completely-normal-implies-normal.md).

The [submetacompact covering argument](countably-compact-submetacompact-implies-compact.md)
makes each closed countably compact subspace compact. Thus
[every neighbourhood contains a compact neighbourhood](compact-neighbourhoods-inside-normal.md)
of the same point. $\blacksquare$
