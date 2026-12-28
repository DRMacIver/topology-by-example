---
name: Alexandrov nodec spaces have torsion-free homology
kind: implication
hypotheses: [alexandrov, nodec]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.NodecSpace.torsionFree_homology_of_alexandrov
---
## Statement

Every [Alexandrov](../properties/alexandrov.md)
[nodec](../properties/nodec.md) space has
[torsion-free homology](../properties/torsion-free-homology.md).

## Proof

The Kolmogorov quotient is
[submaximal](kolmogorov-quotient-alexandrov-nodec-submaximal.md),
so it has
[torsion-free homology](submaximal-implies-torsion-free-homology.md).
The quotient projection
[reflects this property](kolmogorov-quotient-torsion-free-homology.md). $\blacksquare$
