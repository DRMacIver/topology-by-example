---
name: Dense compact sets in weakly locally compact quasi-H-closed spaces
kind: general
concerns:
  properties: [quasi-h-closed, weakly-locally-compact]
status: lean
lean: TopologyByExample.QuasiHClosedSpace.compact_dense
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[quasi-H-closed](../properties/quasi-h-closed.md) space contains a dense
compact set.

## Proof

The interiors of compact sets form an open cover. Choose a
[finite subfamily with dense union](quasi-h-closed-dense-union.md).
The union of the corresponding compact sets is compact and dense. $\blacksquare$
