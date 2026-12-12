---
name: Locally finite families of nonempty open sets in weakly Lindelöf spaces are countable
kind: general
concerns:
  properties: [weakly-lindelof]
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.countable_nonempty
---
## Statement

In a [weakly Lindelöf](../properties/weakly-lindelof.md) space every
[locally finite](../properties/sigma-locally-finite-base.md) family of
nonempty open sets is countable.

## Proof

Let $\mathcal V$ be such a family. Cover the space by open sets each
meeting only finitely many members of $\mathcal V$. Choose a countable
subfamily of this cover with dense union. Every member of $\mathcal V$
meets at least one of these countably many open sets, so $\mathcal V$
is a countable union of finite families. $\blacksquare$
