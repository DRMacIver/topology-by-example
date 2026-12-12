---
name: Line with finitely many (at least two) origins
aliases: [line with two origins, 'real line with a doubled origin']
family: lines-with-origins
hypothesis: [finite, nontrivial]
hypothesis_phrase: "$I$ is finite and has at least two elements"
order: 1
witness: {I: "Bool"}
example: 'a two-element set $I$, the line with two origins'
example_name: the line with two origins
cross_ids:
  pi-base: S000083
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "(TopologyByExample.WithOrigins.chart_injective (p := (0 : ℝ)) false).nontrivial"}
lean:
  module: TopologyByExample.Theorems.LinesWithOrigins
forms:
  subject: the line with finitely many (at least two) origins
---
## Definition

The [line with origins](../../families/lines-with-origins/index.md) indexed by a finite set $I$
with at least two elements: the real line with $0$ replaced by finitely many origins $0_i$, at
least two. The example is the line with two origins, for $I = \{0, 1\}$.

## Description

The space is
[locally homeomorphic to the real line](../../families/lines-with-origins/results/locally-homeomorphic-to-the-line.md)
but not Hausdorff: [two origins have no disjoint neighbourhoods](../../families/lines-with-origins/results/neighbourhoods-of-origins-meet.md).
With finitely many origins it keeps several good properties of the line: it is
[second countable](../../families/lines-with-origins/values/second-countable.md),
[locally relatively compact](../../families/lines-with-origins/values/locally-relatively-compact.md)
and [paracompact](../../families/lines-with-origins/values/paracompact.md). So second countability,
paracompactness and local relative compactness together do not give the Hausdorff property.
