---
name: The closed sets are countable or cocountable
status: lean
lean: TopologyByExample.Independence.ThinFedorchuk.closedSizes
order: 1
---
## Statement

Every closed subset of the [first-exit subspace](../index.md) is
countable or has countable complement.

## Proof

Each $E_\alpha$ contains all but countably many selected points.
For a relatively closed set $A$, if $p\notin\overline A$ then some $E_\alpha$
misses $A$, so $A$ is countable. Otherwise the
[fibre property](../../fedorchuk-compactum/results/closed-fibres.md)
puts some $E_\alpha$ in $\overline A$, so $A$ contains all but countably
many selected points. $\blacksquare$
