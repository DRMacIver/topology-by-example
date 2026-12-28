---
name: Finite generation of fundamental groups in nodec spaces
kind: implication
hypotheses: [nodec, finitely-generated-homology]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.NodecSpace.fg_pi1_of_homology
---
## Statement

A [nodec](../properties/nodec.md) space with
[finitely generated total homology](../properties/finitely-generated-homology.md)
has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

In particular the first integral homology group is finitely generated.
Since every fundamental group is [free](nodec-free-fundamental-groups.md),
the [first homology criterion](free-fundamental-group-fg-first-homology.md)
applies. $\blacksquare$
