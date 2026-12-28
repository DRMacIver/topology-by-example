---
name: Every nodec space has torsion-free homology
kind: implication
hypotheses: [nodec]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.NodecSpace.torsionFree_homology
---
## Statement

Every [nodec](../properties/nodec.md) space has
[torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

Every fundamental group $G$ is [free](nodec-free-fundamental-groups.md).
The natural projection from the free group on the underlying set
of $G$ to $G$ admits a homomorphic section. Indeed, send each
element $b$ of a free basis to the generator $[b]$ and extend
by freeness. This gives [partial lifts](order-two-partial-lifts.md)
for every finite subset of $G$ at once.

The space is also [aspherical](nodec-implies-aspherical.md), so
the [torsion-free homology theorem for partial lifts](partial-lifts-torsion-free-homology.md)
applies. $\blacksquare$
