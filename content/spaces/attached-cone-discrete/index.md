---
name: "Cone with attached lines over a nonempty second countable locally path connected space"
family: attached-cones
hypothesis: [nonempty, second-countable, locally-path-connected]
order: 1
witness: {X: "ℕ"}
example: "the discrete natural numbers"
example_name: "the cone with attached lines over the discrete naturals"
construction: base
lean:
  module: TopologyByExample.Spaces.AttachedConeExamples
forms:
  subject: "a cone with attached lines over a nonempty second countable locally path connected space"
---
## Definition

Take a [cone with attached lines](../../families/attached-cones/index.md)
over a nonempty second countable locally path connected regular Hausdorff
space $X$. For example, the [discrete natural numbers](../discrete-naturals/index.md)
give countably many radial segments with a common apex, with a line
attached at every point.

## Description

The attachment is [locally path connected](../../families/attached-cones/values/locally-path-connected.md).
Since $X$ is [metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md)
and a [D-space](../../theorems/second-countable-t1-implies-van-douwen-d-space.md),
the result is [submetrizable](../../families/attached-cones/values/submetrizable.md)
and a [D-space](../../families/attached-cones/values/d-space.md).
It is [weakly first countable](../../families/attached-cones/values/weakly-first-countable.md)
but [fails to be Fréchet–Urysohn](../../families/attached-cones/values/not-frechet.md).
