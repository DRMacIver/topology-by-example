---
name: 'Countably many path components and the Lindelöf property'
kind: general
concerns:
  properties: [locally-lindelof, para-lindelof, path-connected, lindelof]
status: lean
lean: TopologyByExample.LocallyLindelofSpace.lindelof_of_pathComponents
---
## Statement

Every [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space with at most
countably many path components is [Lindelöf](../properties/lindelof.md).

## Proof

Take a [partition into clopen Lindelöf pieces](locally-lindelof-para-lindelof-clopen-partition.md).
Each path component is connected, so it meets just one piece.
Thus there are only countably many nonempty pieces.
A countable union of Lindelöf subspaces is Lindelöf. $\blacksquare$
