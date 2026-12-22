---
name: 'Almost discrete spaces have finite fundamental groups'
kind: implication
hypotheses: [almost-discrete]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.finitePiOne
---
## Statement

The fundamental group of an [almost discrete](../properties/almost-discrete.md) space is
[finite](../properties/finite-fundamental-group.md) at every basepoint.

## Proof

Every such fundamental group is [trivial](almost-discrete-trivial-fundamental-group.md),
hence finite. $\blacksquare$
