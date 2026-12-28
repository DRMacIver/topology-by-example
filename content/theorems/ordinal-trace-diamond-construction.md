---
name: 'A noncompact pseudocompact space of countable extent with a $G_\delta$-diagonal under diamond'
kind: general
concerns:
  properties: [pseudocompact, compact, countable-extent, gdelta-diagonal, t2, completely-regular]
axioms: [diamond]
status: lean
lean: TopologyByExample.CompactTraces.diamond_example
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 2.3(2) and Question 2.4(1), author copy p. 5'
    note: 'Buzyakova’s example requires only CH. This argument uses diamond to construct the ordinal patches.'
---
## Statement

Under [diamond](../axioms/diamond.md) there exists a Tychonoff
[ordinal trace extension](../families/ordinal-trace-extensions/index.md)
that is [pseudocompact](../properties/pseudocompact.md) and noncompact
and has both [countable extent](../properties/countable-extent.md)
and a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

The [diamond patch construction](ordinal-patch-diamond-construction.md)
gives patches catching all uncountable sets and a table of labels
with independent neighbourhoods.
Their [compact open base](../families/ordinal-patches/results/base.md)
has size at most $\aleph_1$, and
[each countable subfamily misses a nonempty basic set](../families/ordinal-patches/results/fresh.md).
Since [diamond implies CH](diamond-implies-ch.md),
we may [assign hitting traces](ordinal-trace-hitting.md).

The resulting extension is [Hausdorff](../families/ordinal-trace-extensions/values/t2.md)
and [completely regular](zero-dimensional-implies-completely-regular.md)
by its [clopen base](../families/ordinal-trace-extensions/values/zero-dimensional.md).
It is [noncompact](../families/ordinal-trace-extensions/values/compact.md).
Hitting gives [pseudocompactness](../families/ordinal-trace-extensions/results/pseudocompactness.md),
catching uncountable sets gives
[countable extent](../families/ordinal-trace-extensions/results/extent.md)
and the labels give a
[$G_\delta$-diagonal](../families/ordinal-trace-extensions/results/diagonal.md). $\blacksquare$
