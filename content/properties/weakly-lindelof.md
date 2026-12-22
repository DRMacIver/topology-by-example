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

The weakly Lindelöf property is a common generalisation of
[Lindelöfness](lindelof.md) and the
[countable chain condition](countable-chain-condition.md), requiring only a
countable subfamily with dense union rather than a countable subcover. It arises
frequently in cardinal-invariant theory and in the study of products and
continuous images where neither the Lindelöf property nor the countable chain
condition alone suffices.
