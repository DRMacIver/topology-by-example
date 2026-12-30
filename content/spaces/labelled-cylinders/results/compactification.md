---
name: A Corson compactification
order: 14
status: lean
lean: TopologyByExample.LabelledCylinders.corson_compactification
---
## Statement

The space $X$ embeds as a dense subspace of a
[Corson compact space](../../../properties/corson-compact.md).

## Proof

Consider the [clopen base](../zero-dimensional.md).
An ultrafilter converging to $x$ can contain only members of the base
which contain $x$, since otherwise the open complement would also
belong to the ultrafilter. There are [at most countably many](../point-countable-base.md)
such members. A nonconvergent ultrafilter contains [only finitely
many members](ultrafilters.md). Since $X$ is [Hausdorff](../t2.md),
the [clopen base criterion](../../../theorems/corson-compactification-from-clopen-base.md)
applies. $\blacksquare$
