---
name: 'Compact remainders at weight at most $\aleph_1$'
kind: general
concerns:
  properties: [compact, t2, separable]
status: lean
lean: TopologyByExample.MooreTraces.remainder
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: 'Theorems 2.3 and 2.5(b), p. 149, and 4.7, p. 154'
    note: 'The nonempty hypothesis excludes an infinite discrete compact space with empty remainder.'
---
## Statement

Let $X$ be a nonempty compact Hausdorff space of weight
at most $\aleph_1$. It embeds as a closed subspace of a
compact Hausdorff space of the same weight, with weight
taken to be at least $\aleph_0$. Its complement is countably
infinite, dense and discrete.

## Proof

Take the [simultaneous trace extension](moore-trace-simultaneous.md).
It is compact, [Hausdorff](../families/moore-trace-extensions/values/t2.md)
and has [the same weight](../families/moore-trace-extensions/results/weight.md).
The [closed copy of $X$](../families/moore-trace-extensions/results/embedding.md)
has as its complement exactly the
[isolated integers](../families/moore-trace-extensions/results/isolated.md),
which are [dense](../families/moore-trace-extensions/values/separable.md). $\blacksquare$
