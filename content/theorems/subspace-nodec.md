---
name: Subspaces of nodec spaces are nodec
kind: general
concerns:
  properties: [nodec]
status: lean
lean: TopologyByExample.NodecSpace.of_isEmbedding
---
## Statement

If $X$ embeds in a [nodec](../properties/nodec.md) space $Y$, then $X$ is nodec.

## Proof

Identify $X$ with its image. Let $A$ be nowhere dense in $X$. If some
nonempty open set $U$ of $Y$ lies in the closure of $A$ in $Y$, then $U$
meets $A$. So $U\cap X$ is a nonempty relatively open subset of the closure
of $A$ in $X$, a contradiction. Thus $A$ is nowhere dense in $Y$, hence
closed in $Y$ and in $X$. $\blacksquare$
