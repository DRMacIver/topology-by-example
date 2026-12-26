---
name: "Cone with attached lines over a second countable space failing local connectedness"
family: attached-cones
hypothesis: [nonempty, second-countable, not-locally-connected]
order: 2
witness: {X: "ℕ → Bool"}
witness_proofs:
  not-locally-connected: "TopologyByExample.AttachedCone.cantor_not_locallyConnected"
example: "Cantor space"
example_name: "the cone with attached lines over Cantor space"
construction: base
lean:
  module: TopologyByExample.Spaces.AttachedConeExamples
forms:
  subject: "a cone with attached lines over a second countable space failing local connectedness"
---
## Definition

Take a [cone with attached lines](../../families/attached-cones/index.md)
over a nonempty second countable regular Hausdorff space $X$ which is
not locally connected. For example, [Cantor space](../cantor-set/index.md)
is infinite, compact and totally disconnected. If it were locally
connected it would be [discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md)
and hence finite.

## Description

The result is [contractible](../../families/attached-cones/values/contractible.md)
but [fails local connectedness](../../families/attached-cones/values/not-locally-connected.md).
The base is [metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md),
so it is [perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md).
This [passes to the attachment](../../families/attached-cones/values/perfectly-normal.md),
as does the [D-space property](../../families/attached-cones/results/d-space.md)
of a [second countable $T_1$ space](../../theorems/second-countable-t1-implies-van-douwen-d-space.md).
