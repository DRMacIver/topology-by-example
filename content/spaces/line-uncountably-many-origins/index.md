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
[separable](../../families/lines-with-origins/values/separable.md): the nonzero rationals are dense.
Its uncountably many origins form an uncountable set
[without accumulation points](../../families/lines-with-origins/values/not-countable-extent.md), so, since
[Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md), it is
not Lindelöf, and, since
[second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md), it is
not second countable. So a separable first countable space need not be second countable, even when it
is [locally homeomorphic to the real line](../../families/lines-with-origins/results/locally-homeomorphic-to-the-line.md).
