---
name: Finite generation of homology in Alexandrov nodec spaces
kind: implication
hypotheses: [alexandrov, nodec, finitely-generated-homology]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.NodecSpace.fg_of_alexandrov_homology
---
## Statement

An [Alexandrov](../properties/alexandrov.md)
[nodec](../properties/nodec.md) space with
[finitely generated total homology](../properties/finitely-generated-homology.md)
has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

The Kolmogorov quotient is
[submaximal](kolmogorov-quotient-alexandrov-nodec-submaximal.md)
and has
[finitely generated total homology](kolmogorov-quotient-finitely-generated-homology.md).
It therefore has
[finitely generated fundamental groups](submaximal-finitely-generated-homology-imply-finitely-generated-fundamental-group.md).
This conclusion [passes back to the space](kolmogorov-quotient-finitely-generated-fundamental-group.md). $\blacksquare$
