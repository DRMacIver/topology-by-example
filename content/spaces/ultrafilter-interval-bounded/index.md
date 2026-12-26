---
name: Bounded interval with ultrafilter endpoints
family: ultrafilter-intervals
hypothesis: [interval, finite]
hypothesis_phrase: '$U$ is a bounded open interval'
order: 1
witness: {D: TopologyByExample.UltrafilterIntervals.Domain.unit}
witness_proofs:
  interval: TopologyByExample.UltrafilterIntervals.Domain.unit_interval
  finite: TopologyByExample.UltrafilterIntervals.Domain.unit_finite
example: 'the open interval $(0,1)$'
example_name: 'the unit interval with ultrafilter endpoints'
construction: base
lean:
  module: TopologyByExample.Spaces.UltrafilterIntervalExamples
forms:
  subject: a bounded interval with ultrafilter endpoints
---
## Definition

Take [the space $Y(U)$](../../families/ultrafilter-intervals/index.md)
for a nonempty bounded open interval $U$. For example, $U=(0,1)$
gives the segment $K(0,1)$.

## Description

The space is [compact](../../families/ultrafilter-intervals/values/compact.md)
and [connected](../../families/ultrafilter-intervals/values/connected.md).
It has [unique sequential limits](../../families/ultrafilter-intervals/values/unique-sequential-limits.md)
and a [basis of compact open sets](../../families/ultrafilter-intervals/values/compact-open-basis.md).
The ordinary interval supplies [nonconstant paths](../../families/ultrafilter-intervals/values/not-totally-path-disconnected.md),
although the whole space is [not path connected](../../families/ultrafilter-intervals/values/not-path-connected.md).
