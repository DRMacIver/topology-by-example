---
name: Countable cofinite grid
aliases: [cross topology on two cofinite copies of the natural numbers]
family: cofinite-crosses
hypothesis: [countable-columns, countable-rows]
hypothesis_phrase: 'both $A$ and $B$ are countably infinite'
witness: {A: ℕ, B: ℕ}
example: 'the natural numbers for both sets of labels'
example_name: the countable cofinite grid
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.CofiniteCrosses
forms:
  subject: the countable cofinite grid
---
## Definition

Use the [cross topology](../../families/cofinite-crosses/index.md)
on $\mathbb N\times\mathbb N$, with the cofinite topology in each
direction. A set is open if it contains all but finitely many points
of each row or column that it meets.

## Description

The grid is [hyperconnected](../../families/cofinite-crosses/values/hyperconnected.md)
and [locally connected](../../families/cofinite-crosses/values/locally-connected.md),
yet [every path is constant](../../families/cofinite-crosses/values/totally-path-disconnected.md).
The first $n$ rows together with the first $n$ columns give a
[compact testing sequence](../../families/cofinite-crosses/values/k-omega-1-space.md).
The space is [symmetrizable](../../families/cofinite-crosses/values/symmetrizable.md)
but [fails the Fréchet–Urysohn property](../../families/cofinite-crosses/values/not-frechet-urysohn.md).
