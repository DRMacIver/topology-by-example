---
value: false
status: lean
lean: TopologyByExample.BoundaryGerms.not_finite_dimension
---
## Proof

The projection onto the ordinary square is open. Its fibres
are singletons off the Cantor set on the lower edge, hence
over a dense set. On the closed subspace of extra points
it factors through the ordinary Cantor set via the
[continuous bijection](../cantor-germ-remainder/submetrizable.md)
from the finer topology.

The finer space is locally countable and locally compact
Hausdorff, so its
[isolated points are dense](../../theorems/td-locally-countable-baire-imply-dense-isolated-points.md).
Their images are dense in the ordinary Cantor set and have
open fibres. The ordinary Cantor set is nonempty, metrizable
and Baire with no isolated points. The
[open fibre obstruction](../../theorems/closed-subspace-open-fibres-infinite-dimension.md)
therefore gives infinite covering dimension, even though the
space is [locally a two-dimensional half-space](locally-n-euclidean-half-space.md).
$\blacksquare$
