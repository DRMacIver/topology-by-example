---
name: Commutativity of fundamental groups in Alexandrov nodec spaces
kind: implication
hypotheses: [alexandrov, nodec, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.NodecSpace.fg_of_alexandrov_abelian
---
## Statement

An [Alexandrov](../properties/alexandrov.md)
[nodec](../properties/nodec.md) space with
[abelian fundamental groups](../properties/abelian-fundamental-group.md)
has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

The Kolmogorov quotient is
[submaximal](kolmogorov-quotient-alexandrov-nodec-submaximal.md)
and has
[abelian fundamental groups](kolmogorov-quotient-abelian-fundamental-group.md).
It therefore has
[finitely generated fundamental groups](submaximal-abelian-fundamental-group-imply-finitely-generated-fundamental-group.md).
This conclusion [passes back to the space](kolmogorov-quotient-finitely-generated-fundamental-group.md). $\blacksquare$
