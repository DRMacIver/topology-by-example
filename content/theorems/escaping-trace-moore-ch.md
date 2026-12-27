---
name: 'Pseudocompact Moore extensions at weight at most the continuum under CH'
kind: general
concerns:
  properties: [moore-space, weight-at-most-c, separable, pseudocompact]
axioms: [ch]
status: lean
lean: TopologyByExample.EscapingTraces.extension_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Let $X$ be a [Moore space](../properties/moore-space.md)
of [weight at most the continuum](../properties/weight-at-most-c.md),
admitting a [complete development](escaping-trace-ultrafilter.md).
Then $X$ embeds as a closed subspace of a
[separable](../properties/separable.md)
[pseudocompact](../properties/pseudocompact.md) Moore space in which
every locally finite indexed family of nonempty open sets is finite.

## Proof

The empty space serves as its own extension.
For nonempty $X$ choose a base of size at most $\aleph_1$
and [assign traces and almost disjoint sets together](escaping-trace-ch-coding.md).
This gives a [closed embedding](../families/escaping-trace-extensions/results/embedding.md).
Completeness gives the [Moore property](../families/escaping-trace-extensions/values/moore-space.md).
The extension is [separable](../families/escaping-trace-extensions/values/separable.md)
and [pseudocompact](../families/escaping-trace-extensions/values/pseudocompact.md),
and its [locally finite families](../families/escaping-trace-extensions/results/finite.md)
of nonempty opens are finite. $\blacksquare$
