---
name: Paracompact Knaster–Kuratowski bouquets
kind: transfer
operator: knaster-bouquet
clauses: [[~arg1.paracompact, ~arg1.t2, result.paracompact]]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.paracompact
lean_proof: "fun h₁ h₂ ↦ TopologyByExample.KnasterDowkerBouquet.paracompact"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) over a
[paracompact](../properties/paracompact.md) [Hausdorff](../properties/t2.md)
space is paracompact.

## Proof

We construct a σ-locally finite open refinement of any open cover.
Keep one member containing the apex. Around each point of the base take
an open collar inside a member of the cover, of width at most one third
of the distance from the foot to the apex. Refine the traces of the collars
on the base by a locally finite open cover and give each new set the width
of a collar whose trace contains it. These narrower collars form a locally
finite family. They miss a neighbourhood of the apex, and elsewhere local
finiteness follows by projection to the base.

On the fan with the foot and apex removed, take a countable basis of open
sets at positive distance from both points. For each basis element take
all its copies in the open petals that lie in some member of the cover.
This family is locally finite because it stays away from the apex and the
base, and each open petal meets at most one copy. These families cover
the open petals and complete the refinement. The bouquet is regular, so
Michael's criterion gives paracompactness. $\blacksquare$
