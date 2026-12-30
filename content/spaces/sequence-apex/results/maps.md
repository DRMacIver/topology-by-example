---
name: 'The continuous self-maps are constants and partial collapses'
order: 8
status: lean
lean: TopologyByExample.SequenceApex.classification
---
## Statement

A function $f\colon X\to X$ is continuous exactly when it is constant
or, for some clopen $U\subseteq X\setminus\{p\}$ in the punctured
space, it is given by
$$
f(x)=\begin{cases}x&x\in U,\\p&x\notin U.\end{cases}
$$

## Proof

The space is [connected](../has-dispersion-point.md) and
[Tychonoff](../completely-regular.md), with a
[totally separated puncture](puncture.md). Every continuous self-map
has [small image of the moved points](moved-image.md), so the
[partial collapse criterion](../../../theorems/small-moved-image-collapse.md)
applies. Conversely constants are continuous, and a partial collapse
is continuous on the open puncture and maps every neighbourhood of
$p$ into itself. $\blacksquare$
