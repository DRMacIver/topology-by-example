---
value: false
status: lean
lean: TopologyByExample.GapSheets.NetWeb.meagre
lean_proof: "fun h ↦ h TopologyByExample.GapSheets.NetWeb.meagre"
---
The sine continuum network is [connected](../sine-continuum-network/connected.md). It is a [locally connected](../sine-continuum-network/locally-connected.md) metrizable space [without nonconstant paths](../sine-continuum-network/totally-path-disconnected.md) and, being connected with more than one point, it has [no isolated points](../../theorems/connected-t1-has-isolated-point-implies-subsingleton.md). So it is [nowhere locally compact](../../theorems/locally-connected-metrizable-pathless-no-isolated-implies-nowhere-locally-compact.md). As it is also [σ-compact](../sine-continuum-network/sigma-compact.md), it is [meagre in itself](../../theorems/sigma-compact-kc-nowhere-locally-compact-implies-first-category.md). By the [first property of the web](../../theorems/gap-sheets-web.md), there are countably many edges, and their ends are dense in $X$. So the claim follows from the theorem on [meagre graphs with metric edges](../../theorems/metric-edge-graph-meagre.md). $\blacksquare$
