---
name: The limit column of a fence envelope
kind: general
status: lean
lean: TopologyByExample.FenceEnvelope.isClosedEmbedding_base
concerns:
  operators: [fence-envelope]
---
## Statement

The map $x\mapsto(\infty,x)$ embeds $X$ as a closed subspace of its
[fence envelope](../operators/fence-envelope.md) $E(X)$.

## Proof

The map is injective. It is continuous because every open subset of the
envelope has open trace on $\mathbb N^*\times X$.

For $C$ closed in $X$, the complement of $\{\infty\}\times C$ contains
every numbered column and has open trace on $\mathbb N^*\times X$.
Thus it is open in $E(X)$. The map is closed, so it is a closed
embedding. $\blacksquare$
