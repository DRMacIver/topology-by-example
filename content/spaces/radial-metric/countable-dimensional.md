---
value: true
status: lean
lean: TopologyByExample.RadialMetric.countableDimensional
---
Take a [countable cover of the Euclidean plane by zero-dimensional
subspaces](../../theorems/finite-dimensional-second-countable-regular-implies-countable-dimensional.md).
Each piece remains zero-dimensional in the radial metric. Indeed,
every relatively clopen subset of the piece stays relatively clopen,
since the identity map to the Euclidean plane is continuous. At the
origin these sets still form a neighbourhood base because the balls
there are unchanged.

At a nonzero point, take a relatively clopen neighbourhood missing
the origin and intersect it with the line through the point and the
origin. This intersection is relatively closed because the line is
closed, and relatively open because the punctured line is open in
the radial metric. Such intersections form a neighbourhood base by
the [Euclidean metric on the line](results/lines-euclidean.md).
$\blacksquare$
