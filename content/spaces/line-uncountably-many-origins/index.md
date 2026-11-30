---
name: Line with uncountably many origins
aliases: [line with continuum many origins]
family: lines-with-origins
hypothesis: [uncountable]
hypothesis_phrase: "$I$ is uncountable"
order: 3
witness: {I: "ℝ"}
example: 'the real numbers $I = \mathbb{R}$'
example_name: the line with continuum many origins
cross_ids:
  pi-base: S000085
construction: base
lean:
  module: TopologyByExample.Theorems.LinesWithOrigins
forms:
  subject: the line with uncountably many origins
---
## Definition

The [line with origins](../../families/lines-with-origins/index.md) indexed by an uncountable set
$I$: the real line with $0$ replaced by uncountably many origins $0_i$. The example is
$I = \mathbb{R}$, the line with continuum many origins.

## Description

The space is [first countable](../../families/lines-with-origins/values/first-countable.md) and
[separable](../../families/lines-with-origins/values/separable.md), since every copy of the line
through one origin is dense, but its uncountably many origins form a set
[without accumulation points](../../families/lines-with-origins/values/not-countable-extent.md),
so it is neither Lindelöf nor second countable.
