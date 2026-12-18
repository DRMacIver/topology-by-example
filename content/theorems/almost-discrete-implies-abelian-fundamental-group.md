---
name: 'Almost discrete spaces have abelian fundamental groups'
kind: implication
hypotheses: [almost-discrete]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.abelian
---
## Statement

The fundamental group of an [almost discrete](../properties/almost-discrete.md) space is
[abelian](../properties/abelian-fundamental-group.md) at every basepoint.

## Proof

Every such fundamental group is [trivial](almost-discrete-trivial-fundamental-group.md),
hence abelian. $\blacksquare$
