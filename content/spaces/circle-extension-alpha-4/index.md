---
name: 'Connected pseudocompact extension of the labelled almost-disjoint space'
family: circle-matrix-extensions
hypothesis: [four]
witness:
  X: 'TopologyByExample.Alpha.Slice.Point'
  h: 'TopologyByExample.Alpha.Slice.separation'
witness_proofs:
  four: '⟨TopologyByExample.Alpha.Slice.four, TopologyByExample.Alpha.Slice.not_three⟩'
example: 'the extension of the labelled almost-disjoint space'
example_name: 'the connected extension of the labelled almost-disjoint space'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.AlphaTwoTorusBranch
forms:
  subject: 'the connected extension of the labelled almost-disjoint space'
---
## Definition

Use the [labelled almost-disjoint space](../labelled-almost-disjoint-space/index.md)
as $X$ in the [circle matrix extension](../../families/circle-matrix-extensions/index.md).
This space [has $\alpha_4$](../labelled-almost-disjoint-space/alpha-4.md)
and [fails $\alpha_3$](../labelled-almost-disjoint-space/alpha-3.md).

## Description

The extension is
[connected](../../families/circle-matrix-extensions/values/connected.md)
and [pseudocompact](../../families/circle-matrix-extensions/values/pseudocompact.md).
It [has $\alpha_4$](../../families/circle-matrix-extensions/values/four-alpha-4.md)
and [fails $\alpha_3$](../../families/circle-matrix-extensions/values/four-alpha-3.md).
All [compact subsets](../../families/circle-matrix-extensions/values/compact-sets-countable.md)
are countable.
