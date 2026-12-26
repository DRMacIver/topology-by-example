---
name: Disconnected noncompact open set with ultrafilter endpoints
family: ultrafilter-intervals
hypothesis: [gap, other]
hypothesis_phrase: '$U$ is disconnected and is not a finite union of bounded open intervals'
order: 4
witness: {D: TopologyByExample.UltrafilterIntervals.Domain.punctured}
witness_proofs:
  gap: TopologyByExample.UltrafilterIntervals.Domain.punctured_gap
  other: TopologyByExample.UltrafilterIntervals.Domain.punctured_not_finite
example: 'the punctured line $\mathbb{R}\setminus\{0\}$'
example_name: 'the punctured line with ultrafilter endpoints'
construction: base
lean:
  module: TopologyByExample.Spaces.UltrafilterIntervalExamples
forms:
  subject: a disconnected noncompact open set with ultrafilter endpoints
---
## Definition

Take [the space $Y(U)$](../../families/ultrafilter-intervals/index.md)
for a disconnected open set $U$ that is not a finite union of bounded
open intervals. For instance, $U=\mathbb{R}\setminus\{0\}$ omits the
ordinary zero and retains both fibres over zero.

## Description

The space is [disconnected](../../families/ultrafilter-intervals/values/not-connected.md)
and [noncompact](../../families/ultrafilter-intervals/values/not-compact.md).
In the example, the [two sides of zero](../../families/ultrafilter-intervals/results/connectedness.md)
are separated even though each contains a
[closed copy of the Stone–Čech remainder](../../families/ultrafilter-intervals/results/fibres.md)
over the same coordinate.
