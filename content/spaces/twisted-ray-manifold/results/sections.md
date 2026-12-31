---
name: Closing the sections already loses the diagonal
status: lean
lean: TopologyByExample.ChartDiagonal.not_closedSections
order: 3
---
## Statement

For every sequence $(G_n)$ of open neighbourhoods of the diagonal
in $X^2$ there are distinct $P,Q\in X$ with
$$Q\in\bigcap_n\overline{\{R:(P,R)\in G_n\}}.$$

## Proof

The space is [perfectly normal](../perfectly-normal.md).
Its [Euclidean charts](../locally-n-euclidean.md) give local
connectedness and compact neighbourhoods. If a sequence isolated
every point by the closures of its sections, the
[diagonal equivalence](../../../theorems/closed-sections-normal-compression.md)
would give a coarser metric. This contradicts
[non-submetrizability](../submetrizable.md). $\blacksquare$
