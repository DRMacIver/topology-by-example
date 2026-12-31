---
name: Two disjoint zero sets admit no clopen separator
status: lean
lean: TopologyByExample.ColourGraph.no_clopen_separator
order: 40
---
## Statement

Write $q:X\to[0,1]$ for vertical projection. No clopen subset of $X$
contains $q^{-1}(0)$ and misses $q^{-1}(1)$.

## Proof

The endpoint fibres are the disjoint zero sets of $q$ and $1-q$.
The base is a P-space by its definition using countable requirements
and is Baire by [the dense open refinement argument](../../../theorems/dense-colours-under-countable-refinement.md).
Since [every colour is dense on the base](dense-colours.md),
a clopen separator would [descend to a clopen separator](../../../theorems/dense-colour-graph-clopen-separator.md)
of the endpoints of the connected interval. $\blacksquare$
