---
property: productively-lindelof
value: false
status: lean
lean: TopologyByExample.IdealPoint.Ranked.mixed_not_productive
lean_proof: 'TopologyByExample.IdealPoint.Ranked.mixed_not_productive k'
---
Use the [countable projection](../results/projection-hits.md)
for $n=0$, preceded in the case of $X_0$ by the
[map fixing the array](../results/admission-comparison.md).
The projected array points form an uncountable set. Each
singleton accounts for only countably many ordinals, and there
are $\aleph_1$ indices. Each compact subset of the image meets
this set in only countably many points.

The complement of the image in the countable binary cube is
second countable and hence Lindelöf. The
[compact test](../../../theorems/productively-lindelof-thin-subsets.md)
excludes productive Lindelöfness of the image. The same holds
for every nonempty product since the image is a
[continuous image](../../../theorems/productively-lindelof-continuous-images.md)
of the product by projecting first to a factor. $\blacksquare$
