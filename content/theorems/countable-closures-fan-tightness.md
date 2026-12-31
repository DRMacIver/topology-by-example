---
name: 'Testing fan tightness on closures of countable sets'
kind: general
concerns:
  properties: [countable-tightness, countable-fan-tightness, countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.fan_of_countable_closures
---
## Statement

Let $X$ have [countable tightness](../properties/countable-tightness.md).
If the closure of every countable subset has
[countable fan tightness](../properties/countable-fan-tightness.md), then
so does $X$. The same holds for
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Suppose $x\in\overline{A_n}$ for each $n\in\mathbb N$. For each $n$
choose a countable $B_n\subseteq A_n$ with $x\in\overline{B_n}$.
Put $K=\overline{\bigcup_n B_n}$. In $K$ the point $x$ still belongs
to the closure of every $B_n$. Select a finite subset of each $B_n$,
or one point in the strong case, so that $x$ lies in the closure of
the union in $K$. It lies in the closure in $X$ as well.
$\blacksquare$
