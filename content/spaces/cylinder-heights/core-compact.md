---
value: true
status: lean
lean: TopologyByExample.CylinderHeights.core
---
The ambient product $B\times J$ is locally compact. The base $B$ is
compact Hausdorff, and the intervals $(0,a]$ for $0<a<1$ are compact
neighbourhoods in $J$, since any open set containing $a$ covers the whole
interval. Varying $a$ above a given height gives a neighbourhood base.

If $U,V$ are ambient open sets and the trace of $U$ on the strip is
contained in that of $V$, take any $(b,t)\in U$. Some $(b,s)\in U$
with $s>t$ survives since only one point at most was deleted from the
column. Then $(b,s)\in V$, which entails $(b,t)\in V$ by the lower-ray
topology. Thus taking traces reflects inclusion. The
[open trace criterion](../../theorems/core-compact-open-traces.md)
applies since the ambient space is
[core-compact](../../theorems/locally-compact-implies-core-compact.md).
$\blacksquare$
