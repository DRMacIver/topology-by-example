---
name: 'Sequential division in countably compact Baire semitopological groups'
kind: general
concerns:
  properties: [countably-compact, baire, t2, admits-topological-group-structure]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.seqDivision_countablyCompact
---
## Statement

If a [countably compact](../properties/countably-compact.md)
[Baire](../properties/baire.md) [Hausdorff](../properties/t2.md) group
has separately continuous multiplication, then division is
sequentially continuous.

## Proof

Countable compactness supplies a cluster point for every sequence,
in particular for the quotients of two sequences tending to the identity.
Apply the [cluster point criterion](baire-sequential-division.md).
$\blacksquare$
