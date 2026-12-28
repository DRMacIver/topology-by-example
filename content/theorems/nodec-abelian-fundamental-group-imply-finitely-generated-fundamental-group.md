---
name: Abelian fundamental groups in nodec spaces
kind: implication
hypotheses: [nodec, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.NodecSpace.fg_pi1_of_abelian
---
## Statement

A [nodec](../properties/nodec.md) space with
[abelian fundamental groups](../properties/abelian-fundamental-group.md)
has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Each fundamental group is [free](nodec-free-fundamental-groups.md).
Two different elements of a free basis cannot commute, since their
products in the two orders have different reduced words.
Thus at most one generator is needed. $\blacksquare$
