---
name: Finite generation of homology for path connected nodec spaces
kind: implication
hypotheses: [nodec, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.NodecSpace.fg_homology
---
## Statement

A [path connected](../properties/path-connected.md)
[nodec](../properties/nodec.md) space with
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

The space is [aspherical](nodec-implies-aspherical.md) and its
fundamental groups [admit partial lifts](nodec-implies-torsion-free-homology.md)
through free groups. Apply the
[finite generation theorem for partial lifts](partial-lifts-total-homology.md).
$\blacksquare$
