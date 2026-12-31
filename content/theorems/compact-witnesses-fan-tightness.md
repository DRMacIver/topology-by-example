---
name: 'Testing fan tightness on simultaneous compact witnesses'
kind: general
concerns:
  properties: [compact, countable-fan-tightness, countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.CompactFan.Together.fan
---
## Statement

Suppose that whenever $x\in\bigcap_n\overline{A_n}$ for a sequence of
subsets of $X$, some [compact](../properties/compact.md) subspace $K$
containing $x$ satisfies $x\in\overline{K\cap A_n}$ for every $n$.

If all compact subspaces have [countable fan tightness](../properties/countable-fan-tightness.md),
so does $X$. The same holds for [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Choose $K$ as in the hypothesis. In $K$, select finitely many points
from each $K\cap A_n$, or one point from each for the strong form,
so that the union of the selections has $x$ in its closure in $K$.
Every neighbourhood of $x$ in $X$ restricts to a neighbourhood in $K$,
so the same selections work in $X$. $\blacksquare$
