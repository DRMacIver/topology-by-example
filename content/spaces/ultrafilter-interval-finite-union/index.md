---
name: Disconnected finite union of bounded intervals with ultrafilter endpoints
family: ultrafilter-intervals
hypothesis: [gap, finite]
hypothesis_phrase: '$U$ is a disconnected finite union of bounded open intervals'
order: 2
witness: {D: TopologyByExample.UltrafilterIntervals.Domain.split}
witness_proofs:
  gap: TopologyByExample.UltrafilterIntervals.Domain.split_gap
  finite: TopologyByExample.UltrafilterIntervals.Domain.split_finite
example: 'the union $(-1,0)\cup(0,1)$'
example_name: 'the pair of intervals with ultrafilter endpoints at zero'
construction: base
lean:
  module: TopologyByExample.Spaces.UltrafilterIntervalExamples
forms:
  subject: a disconnected finite union of bounded intervals with ultrafilter endpoints
---
## Definition

Take [the space $Y(U)$](../../families/ultrafilter-intervals/index.md)
for a disconnected finite union $U$ of bounded open intervals.
For example, $U=(-1,0)\cup(0,1)$ gives the disjoint segments
$K(-1,0)$ and $K(0,1)$.

## Description

The space is [compact](../../families/ultrafilter-intervals/values/compact.md)
and [disconnected](../../families/ultrafilter-intervals/values/not-connected.md).
In the example the two segments contain opposite fibres over zero and
[neither contains the ordinary zero](../../families/ultrafilter-intervals/results/connectedness.md).
