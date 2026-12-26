---
name: Countable images from the lifting property of the ray projection
kind: general
concerns: {operators: [ray-resolution], properties: [lindelof, metrizable, countable]}
status: lean
lean: TopologyByExample.RaySpace.countable_range_of_lifts
---
## Statement

Suppose the [ray projection](../operators/ray-resolution.md)
$\pi:R(X)\to X$ has the
[relative lifting property](ray-space-lifting.md) for metrizable
spaces and closed subspaces. Every continuous map $f:Z\to X$
from a [Lindelöf](../properties/lindelof.md)
[metrizable](../properties/metrizable.md) space then has
[countable](../properties/countable.md) image.

## Proof

Use the lifting property with the empty closed set to obtain
a continuous $g:Z\to R(X)$ with $\pi g=f$. The image $g(Z)$
is Lindelöf, so it [meets only countably many rays](ray-space-label-support.md).
Its labels form exactly $f(Z)$. $\blacksquare$
