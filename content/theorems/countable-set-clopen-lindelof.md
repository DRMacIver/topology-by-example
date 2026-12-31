---
name: 'Enclosing countable sets in clopen Lindelöf subspaces'
kind: general
concerns:
  properties: [locally-lindelof, para-lindelof]
status: lean
lean: TopologyByExample.DispersionNetwork.enclose
---
## Statement

In a [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space each countable
set is contained in a clopen Lindelöf subspace.

## Proof

Take a [partition into clopen Lindelöf sets](locally-lindelof-para-lindelof-clopen-partition.md).
The pieces meeting the given set are at most countably many, so their
union is Lindelöf and open. The remaining pieces have open union as
well. $\blacksquare$
