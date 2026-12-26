---
name: 'Local cellularity in a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.locally-ccc, arg1.locally-countable]
status: lean
lean: TopologyByExample.DiscreteTailExtension.locallyCountable_of_locallyCCC
---
## Statement

If the [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [locally ccc](../properties/locally-ccc.md),
then $X$ is [locally countable](../properties/locally-countable.md).

## Proof

Take a neighbourhood of a root $x$ satisfying the countable chain
condition, and inside it take a basic neighbourhood $p^{-1}(U)\cap T_n$.
The singletons $\{d(y,n)\}$ for $y\in U$ form a disjoint family of
nonempty open sets in the given neighbourhood, so $U$ is countable. $\blacksquare$
