---
name: 'Finite generation of fundamental groups in submaximal spaces'
kind: implication
hypotheses: [submaximal, finitely-generated-homology]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.SubmaximalSpace.fg_pi1_of_homology
---
## Statement

A [submaximal](../properties/submaximal.md) space with
[finitely generated total homology](../properties/finitely-generated-homology.md)
has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

The fundamental groups are [free](submaximal-free-fundamental-groups.md),
and the first integral homology group is finitely generated.
Apply the [finite generation criterion](free-fundamental-group-fg-first-homology.md). $\blacksquare$
