---
name: Weakly Lindelöf
aliases: []
role: secondary
cross_ids:
  pi-base: P000062
lean: TopologyByExample.WeaklyLindelofSpace X
lean_invariant: TopologyByExample.WeaklyLindelofSpace.invariant
forms:
  adjective: weakly Lindelöf
  predicate: is weakly Lindelöf
  negation: is not weakly Lindelöf
  plural: are weakly Lindelöf
  plural_negation: are not weakly Lindelöf
---
## Definition

A space $X$ is **weakly Lindelöf** if every open cover of $X$ contains
a countable subfamily whose union is dense in $X$.

## Motivation

The weakly Lindelöf property asks that every open cover have a countable subfamily whose union is dense. It is implied both by the [Lindelöf](../theorems/lindelof-implies-weakly-lindelof.md) property and by the [countable chain condition](../theorems/countable-chain-condition-implies-weakly-lindelof.md). For [paracompact](../theorems/weakly-lindelof-paracompact-implies-lindelof.md) spaces it is equivalent to the Lindelöf property. The [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) is weakly Lindelöf but not Lindelöf, and the [deleted Tychonoff plank](../spaces/deleted-tychonoff-plank/index.md) is weakly Lindelöf but does not satisfy the countable chain condition.
