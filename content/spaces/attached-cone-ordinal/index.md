---
name: "Cone with attached lines over a first countable nonparacompact normal space"
family: attached-cones
hypothesis: [nonempty, first-countable, small, normal, countably-paracompact, not-paracompact, not-perfectly-normal, not-locally-connected, non-d]
order: 3
witness: {X: "TopologyByExample.OmegaOne"}
witness_proofs:
  small: "TopologyByExample.AttachedCone.omega_small"
  not-paracompact: "TopologyByExample.AttachedCone.omega_not_paracompact"
  not-perfectly-normal: "TopologyByExample.OmegaOne.not_perfectlyNormalSpace"
  not-locally-connected: "TopologyByExample.AttachedCone.not_locallyConnected_of_not_d TopologyByExample.AttachedCone.omega_not_d"
  non-d: "TopologyByExample.AttachedCone.omega_not_d"
example: "the countable ordinals with the order topology"
example_name: "the cone with attached lines over $\\omega_1$"
construction: base
lean:
  module: TopologyByExample.Spaces.AttachedConeExamples
forms:
  subject: "a cone with attached lines over a first countable nonparacompact normal space"
---
## Definition

Take a [cone with attached lines](../../families/attached-cones/index.md)
over a nonempty normal Hausdorff space $X$ of cardinality at most
$\mathfrak c$. Require $X$ to be first countable and countably
paracompact, but neither paracompact nor perfectly normal. Also assume
it fails local connectedness and the D-space property.

The [first uncountable ordinal](../omega-one/index.md) is an example.
It is countably compact and [not compact](../omega-one/compact.md).
Thus it is [countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md)
but [not paracompact](../../theorems/paracompact-countably-compact-implies-compact.md).
It is [limit point compact](../../theorems/countably-compact-implies-limit-point-compact.md),
so the [D-space property would force compactness](../../theorems/van-douwen-d-space-limit-point-compact-implies-compact.md).
It is totally disconnected and not discrete, so
[local connectedness fails](../../theorems/locally-connected-totally-disconnected-implies-discrete.md).

## Description

The result is [normal](../../families/attached-cones/values/normal.md)
with [$G_\delta$ points](../../families/attached-cones/values/gdelta-points.md).
It is [not paracompact](../../families/attached-cones/values/not-paracompact.md)
and [not a D-space](../../families/attached-cones/values/non-d.md).
