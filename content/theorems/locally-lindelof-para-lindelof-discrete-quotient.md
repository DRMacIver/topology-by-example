---
name: 'A discrete quotient realising the Lindelöf degree'
kind: general
concerns:
  properties: [locally-lindelof, para-lindelof, lindelof, discrete]
status: lean
lean: TopologyByExample.Cardinals.exists_discrete_quotient
---
## Statement

Every [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space $X$ admits a
locally constant surjection $f:X\to D$ onto a discrete space $D$
whose fibres are [Lindelöf](../properties/lindelof.md) and for which
the Lindelöf degree of $X$ satisfies
$$L(X)=\max(\aleph_0,|D|).$$

## Proof

Map each point to its piece in a
[partition into nonempty clopen Lindelöf sets](locally-lindelof-para-lindelof-clopen-partition.md).
The map is locally constant because the pieces are open.
As a disjoint open cover, the partition itself requires $|D|$ members.
For the reverse inequality, given any open cover choose countably
many members covering each piece. $\blacksquare$
