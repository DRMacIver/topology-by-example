---
name: 'Pseudocompact Moore extensions below the splitting number'
kind: general
concerns:
  properties: [moore-space, separable, pseudocompact]
status: lean
lean: TopologyByExample.EscapingTraces.extension_small
---
## Statement

Let $X$ be a [separable](../properties/separable.md)
[Moore space](../properties/moore-space.md) of weight less than the
[splitting number](bounding-dominating-splitting-numbers.md),
admitting a [complete development](escaping-trace-ultrafilter.md).
Then $X$ embeds as a closed subspace of a separable
[pseudocompact](../properties/pseudocompact.md) Moore space in which
every locally finite indexed family of nonempty open sets is finite.

## Proof

The empty space serves as its own extension.
Otherwise choose a [trace extension below the splitting number](escaping-trace-small.md).
The [closed embedding](../families/escaping-trace-extensions/results/embedding.md)
has the required ambient space by
[separability](../families/escaping-trace-extensions/values/separable.md),
[pseudocompactness](../families/escaping-trace-extensions/values/pseudocompact.md),
[the Moore property](../families/escaping-trace-extensions/values/moore-space.md)
and the [locally finite family bound](../families/escaping-trace-extensions/results/finite.md). $\blacksquare$
