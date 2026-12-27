---
property: compact
value: true
status: lean
lean: TopologyByExample.isCompact_markedMandelbrotSet
lean_proof: 'isCompact_iff_compactSpace.mp ((TopologyByExample.isCompact_markedMandelbrotSet z).of_isClosed_subset isClosed_frontier (TopologyByExample.isClosed_markedMandelbrotSet z).frontier_subset)'
---
This is a closed subset of the [compact marked set](../../marked-mandelbrot-sets/values/compact.md). $\blacksquare$
