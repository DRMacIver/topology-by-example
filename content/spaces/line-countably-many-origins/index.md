---
name: Line with countably infinitely many origins
aliases: [line with countably many origins]
family: lines-with-origins
hypothesis: [countable, infinite]
hypothesis_phrase: "$I$ is countably infinite"
order: 2
witness: {I: "ℕ"}
example: 'the natural numbers $I = \mathbb{N}$'
example_name: the line with countably many origins
cross_ids:
  pi-base: S000084
construction: base
lean:
  module: TopologyByExample.Theorems.LinesWithOrigins
forms:
  subject: the line with countably infinitely many origins
---
## Definition

The [line with origins](../../families/lines-with-origins/index.md) indexed by a countably
infinite set $I$: the real line with $0$ replaced by countably infinitely many origins $0_i$. The
example is $I = \mathbb{N}$.

## Description

The space is still [second countable](../../families/lines-with-origins/values/second-countable.md).
But [all the origins lie in the closure of every neighbourhood of any one of them](../../families/lines-with-origins/results/closure-contains-all-origins.md),
while
[a compact set contains only finitely many origins](../../families/lines-with-origins/results/compact-sets-contain-finitely-many-origins.md).
So it is [not locally relatively compact](../../families/lines-with-origins/values/not-locally-relatively-compact.md)
and [not countably paracompact](../../families/lines-with-origins/values/not-countably-paracompact.md),
although it is [locally compact](../../families/lines-with-origins/values/locally-compact.md). Local
compactness, in the sense that every point has a base of compact neighbourhoods, therefore does not
give local relative compactness, even together with second countability.
