---
name: 'Inclusion preserves the component space'
status: lean
lean: TopologyByExample.isHomeomorph_connectedComponentsMap_markedMandelbrotSet
order: 1
---
## Statement

The inclusion $\partial M_z\hookrightarrow M_z$ induces a homeomorphism
on the spaces of connected components with their quotient topologies.

## Proof

The [whole set is compact](../../marked-mandelbrot-sets/values/compact.md) and
[its complement is connected](../../marked-mandelbrot-sets/results/full.md).
Apply the [frontier component theorem](../../../theorems/frontier-components.md)
to obtain the homeomorphism. Its [diameter formula](../../../theorems/frontier-components-diameter.md)
also gives equal diameters for corresponding components. $\blacksquare$
