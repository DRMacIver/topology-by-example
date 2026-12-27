---
name: 'Commutativity of fundamental groups in submaximal spaces'
kind: implication
hypotheses: [submaximal, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.SubmaximalSpace.fg_pi1_of_abelian
---
## Statement

A [submaximal](../properties/submaximal.md) space with
[abelian fundamental groups](../properties/abelian-fundamental-group.md)
has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Each fundamental group is [free](submaximal-free-fundamental-groups.md).
Two distinct free generators would give two different reduced
words by multiplying them in opposite orders. Thus any free basis
has at most one element. $\blacksquare$
