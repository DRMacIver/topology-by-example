---
name: Alexandrov nodec spaces have torsion-free fundamental groups
kind: implication
hypotheses: [alexandrov, nodec]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.NodecSpace.torsionFree_pi_of_alexandrov
---
## Statement

Every [Alexandrov](../properties/alexandrov.md)
[nodec](../properties/nodec.md) space has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The Kolmogorov quotient is
[submaximal](kolmogorov-quotient-alexandrov-nodec-submaximal.md),
so it has
[torsion-free fundamental groups](submaximal-implies-torsion-free-fundamental-group.md).
The quotient projection
[reflects this property](kolmogorov-quotient-torsion-free-fundamental-group.md). $\blacksquare$
