---
name: Unbounded interval with ultrafilter endpoints
family: ultrafilter-intervals
hypothesis: [interval, other]
hypothesis_phrase: '$U$ is an unbounded open interval'
order: 3
witness: {D: TopologyByExample.UltrafilterIntervals.Domain.full}
witness_proofs:
  interval: TopologyByExample.UltrafilterIntervals.Domain.full_interval
  other: TopologyByExample.UltrafilterIntervals.Domain.full_not_finite
example: 'the whole real line $\mathbb{R}$'
example_name: 'the line with ultrafilter endpoints'
construction: base
lean:
  module: TopologyByExample.Spaces.UltrafilterIntervalExamples
forms:
  subject: an unbounded interval with ultrafilter endpoints
---
## Definition

Take [the space $Y(U)$](../../families/ultrafilter-intervals/index.md)
for an unbounded open interval $U$. The choice $U=\mathbb{R}$ gives
the whole space $Y$.

## Description

The space is [connected](../../families/ultrafilter-intervals/values/connected.md)
and [noncompact](../../families/ultrafilter-intervals/values/not-compact.md).
It nevertheless admits a [countable cover by compact open segments](../../families/ultrafilter-intervals/results/cover.md),
so is [hemicompact](../../families/ultrafilter-intervals/values/hemicompact.md).
