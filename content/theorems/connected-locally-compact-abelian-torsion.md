---
name: 'Connected locally compact Hausdorff abelian torsion groups are compact'
kind: general
concerns:
  properties: [admits-topological-group-structure, weakly-locally-compact, t2, connected, compact]
status: lean
lean: TopologyByExample.Alpha.Feathered.compact_of_preconnected_torsion
---
## Statement

Suppose an abelian [topological group](../properties/admits-topological-group-structure.md)
has only elements of finite order. If it is
[weakly locally compact](../properties/weakly-locally-compact.md),
[Hausdorff](../properties/t2.md) and
[connected](../properties/connected.md), it is
[compact](../properties/compact.md).

## Proof

Take a compact neighbourhood of the identity and
[enlarge it to a compact open set](compact-open-enlargement-abelian-torsion.md).
This set is closed by Hausdorffness. It is nonempty, so connectedness
forces it to be the whole group.
$\blacksquare$
