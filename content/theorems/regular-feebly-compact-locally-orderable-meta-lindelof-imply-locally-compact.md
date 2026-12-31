---
name: Regular feebly compact locally orderable meta-Lindelöf spaces are locally compact
kind: implication
hypotheses: [regular, locally-orderable, meta-lindelof, feebly-compact]
conclusion: locally-compact
status: lean
lean: TopologyByExample.LabelledCylinders.locallyCompact_meta
---
## Statement

Every [regular](../properties/regular.md),
[feebly compact](../properties/feebly-compact.md),
[locally orderable](../properties/locally-orderable.md),
[meta-Lindelöf](../properties/meta-lindelof.md) space is
[locally compact](../properties/locally-compact.md).

## Proof

Every point has a linearly orderable neighbourhood. In its subspace
topology it is Hausdorff and
[completely normal](linearly-orderable-implies-completely-normal.md),
hence [normal](completely-normal-implies-normal.md).

The [meta-Lindelöf covering argument](countably-compact-meta-lindelof-implies-compact.md)
makes each closed countably compact subspace compact. Thus
[every neighbourhood contains a compact neighbourhood](compact-neighbourhoods-inside-normal.md)
of the same point. $\blacksquare$
