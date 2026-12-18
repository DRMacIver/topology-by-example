---
name: 'Closed subspaces of pseudoradial spaces are pseudoradial'
kind: general
concerns:
  properties: [pseudoradial]
status: lean
lean: TopologyByExample.RadialMore.Pseudo.of_closedEmbedding
---
## Statement

Every closed subspace of a [pseudoradial](../properties/pseudoradial.md)
space is pseudoradial.

## Proof

Let $A$ be closed in $X$ and $B\subseteq A$ be radially closed in $A$.
Any transfinite sequence in $B$ converging in $X$ has its limit in $A$
and therefore in $B$. So $B$ is radially closed in $X$, hence closed
in $X$ by pseudoradiality. It is then closed in $A$. $\blacksquare$
