---
name: Concentration on the two dense sets of parameters
order: 1
status: lean
lean: TopologyByExample.PairedLuzin.concentrated
---
## Statement

In the [paired Luzin space](../index.md) an open set containing every
$a_i(x)$ has countable complement.

## Proof

For each $i$, the intervals witnessing openness at the points $a_i(x)$
have union a dense open subset of the line, since it contains $D_i$.
Its complement is nowhere dense and so meets the Luzin set in only
countably many points. These are the only possible labels of the
missing isolated points in copy $i$. $\blacksquare$
