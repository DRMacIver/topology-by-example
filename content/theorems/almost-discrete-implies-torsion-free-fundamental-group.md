---
name: 'Almost discrete spaces have torsion-free fundamental groups'
kind: implication
hypotheses: [almost-discrete]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.torsionFreePiOne
---
## Statement

The fundamental group of an [almost discrete](../properties/almost-discrete.md) space is
[torsion-free](../properties/torsion-free-fundamental-group.md) at every basepoint.

## Proof

Every such fundamental group is [trivial](almost-discrete-trivial-fundamental-group.md),
hence torsion-free. $\blacksquare$
