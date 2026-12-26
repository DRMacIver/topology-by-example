---
name: The two closed ordinal sides
order: 4
status: lean
lean: TopologyByExample.ColumnGap.Data.isClosedEmbedding_edge
---
## Statement

Each map $\alpha\mapsto e_s(\alpha)$ is a closed embedding of
$\omega_1$ into $Y$.

## Proof

The maps are [closed embeddings into $X$](../../two-sided-gaps/results/ordinal-sides.md),
and $X$ [embeds into $Y$](open.md). The open neighbourhood $T(n,0)$ of
each new point misses both sides, so the images remain closed.
$\blacksquare$
