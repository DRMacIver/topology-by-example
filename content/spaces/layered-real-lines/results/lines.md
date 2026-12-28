---
name: Horizontal lines are embedded
status: lean
lean: TopologyByExample.Spaces.LayeredLines.embedding_row
---
## Statement

For each $n\in\mathbb Z$, the map $t\mapsto(n,t)$ embeds $\mathbb R$.

## Proof

It is a continuous injection by the [definition](../index.md).
If $V\subseteq\mathbb R$ is open, take $\{n\}\times V$ and add all
levels strictly above $n$. This gives an open set in the space whose
trace on level $n$ is exactly $\{n\}\times V$. $\blacksquare$
