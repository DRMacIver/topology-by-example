---
name: 'Lindelöf neighbourhoods in a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.locally-lindelof, arg1.locally-countable]
status: lean
lean: TopologyByExample.DiscreteTailExtension.locallyCountable_of_locallyLindelof
---
## Statement

If the [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [locally Lindelöf](../properties/locally-lindelof.md),
then $X$ is [locally countable](../properties/locally-countable.md).

## Proof

A Lindelöf neighbourhood of a root $x$ contains some basic neighbourhood
$p^{-1}(U)\cap T_n$. Its intersection with row $n$ is closed in the
Lindelöf neighbourhood and discrete, so it is countable. This intersection
contains $d(y,n)$ for every $y\in U$, making $U$ countable. $\blacksquare$
