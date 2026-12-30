---
name: Every open subset contains a relatively dense cozero set
status: lean
lean: TopologyByExample.ColourGraph.dense_cozero
order: 90
---
## Statement

For every open subset $U$ of the graph there is a [cozero set](../../../glossary/zero-and-cozero-sets.md) $V$
with $V\subseteq U\subseteq\overline V$.

## Proof

The [clopen cuts](nowhere-dense-cuts.md) on the base and
[density of each colour](dense-colours.md) give the hypotheses
of the [dense cozero theorem for graphs](../../../theorems/dense-colour-graph-dense-cozero.md).
The vertical space $[0,1]$ is second countable, metrizable and
has no isolated points. $\blacksquare$
