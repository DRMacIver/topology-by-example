---
name: A compact contractible example with unique sequential limits and a nonclosed coincidence set
kind: general
concerns:
  properties: [compact, contractible, path-connected, unique-sequential-limits, k2-hausdorff]
  spaces: [omega-one-plus-one-doubled-endpoint]
status: lean
lean: TopologyByExample.UniformCone.doubledEndpoint
references:
  - {source: lattenero-reentry, locator: "Open Problem 7.1(2)", note: Question}
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over
[$[0,\omega_1]$ with its endpoint doubled](../spaces/omega-one-plus-one-doubled-endpoint/index.md)
is compact, contractible and path connected. It has
[unique sequential limits](../properties/unique-sequential-limits.md)
and fails to be [$k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

The base is the union of two compact copies of $[0,\omega_1]$.
It has [unique sequential limits](../spaces/omega-one-plus-one-doubled-endpoint/unique-sequential-limits.md)
since a sequence of countable ordinals is bounded below $\omega_1$.
The cone inherits [compactness](uniform-cone-compact.md) and
[uniqueness of sequential limits](uniform-cone-unique-sequential-limits.md).
Scaling height by $1-t$ at time $t$ contracts the cone to its apex,
giving a path there from every point.

The [two copies of the interval](splitting-point-not-k2-hausdorff.md)
violate the closed coincidence condition. This failure
[passes to the cone](uniform-cone-k2-hausdorff.md). $\blacksquare$
