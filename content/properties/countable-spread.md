---
name: Countable spread
aliases: []
role: secondary
cross_ids:
  pi-base: P000197
lean: TopologyByExample.CountableSpread X
lean_invariant: TopologyByExample.Homeomorph.countableSpread_iff
forms:
  noun: countable spread
  predicate: has countable spread
  negation: does not have countable spread
  plural: have countable spread
  plural_negation: do not have countable spread
---
## Definition

A space $X$ has **countable spread** if every [discrete](discrete.md)
subspace of $X$ is [countable](countable.md).

## Motivation

Countable spread rules out uncountable discrete subspaces. It is implied both by [hereditary separability](../theorems/hereditarily-separable-implies-countable-spread.md) and by the [hereditary Lindelöf property](../theorems/hereditarily-lindelof-implies-countable-spread.md), and it implies the [countable chain condition](../theorems/countable-spread-implies-countable-chain-condition.md) and [countable extent](../theorems/countable-spread-implies-countable-extent.md). The [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) satisfies the countable chain condition but contains an uncountable discrete subspace.
