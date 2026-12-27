---
name: "The local countable chain condition with local separability in the other factor"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~arg1.locally-ccc, ~arg2.locally-separable, result.locally-ccc]
exchange: true
status: lean
lean: TopologyByExample.LocallyCCCSpace.prod
lean_proof: "fun h k ↦ TopologyByExample.LocallyCCCSpace.prod"
---
## Statement

If $X$ satisfies [the local countable chain condition](../properties/locally-ccc.md) and $Y$ is [locally separable](../properties/locally-separable.md), then
the [product](../operators/product.md) satisfies [the local countable chain condition](../properties/locally-ccc.md).
The same holds with the factors exchanged.

## Proof

Choose a neighbourhood $S$ of the first coordinate satisfying the
countable chain condition and a separable neighbourhood $T$ of the
second. Choose a countable dense set $D$ in $T$. Any pairwise disjoint
family of nonempty open sets in $S\times T$ meets each slice $S\times\{d\}$
in at most countably many members. Every member meets some such slice
with $d\in D$, so the family is countable. $\blacksquare$
