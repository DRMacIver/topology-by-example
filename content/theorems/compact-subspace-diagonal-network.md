---
name: Countable networks on compact subspaces from a $G_\delta$ diagonal
kind: general
concerns:
  properties: [compact, gdelta-diagonal, countable-network]
status: lean
lean: TopologyByExample.GDeltaSpace.network_of_compact_diagonal
---
## Statement

If $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md),
then every compact subspace of $X$ has a
[countable network](../properties/countable-network.md).

## Proof

The diagonal condition passes to a subspace $K$ by intersecting
the open sets defining the diagonal of $X$ with $K\times K$.
If $K$ is compact, it is in particular $\sigma$-relatively compact.
Apply the [network theorem](sigma-relative-diagonal-countable-network.md) to $K$. $\blacksquare$
