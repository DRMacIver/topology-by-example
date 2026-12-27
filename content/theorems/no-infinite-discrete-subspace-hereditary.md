---
name: "Discrete subspaces of subspaces"
kind: general
concerns: {properties: [no-infinite-discrete-subspace]}
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.of_embedding
---
## Statement

If $X$ embeds in $Y$ and $Y$ has [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md),
then $X$ has none either.

## Proof

The restriction of the embedding to a discrete subspace of $X$
maps it homeomorphically onto a discrete subspace of $Y$. $\blacksquare$
