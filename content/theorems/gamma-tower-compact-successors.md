---
name: 'Countable compactness with normal successors'
kind: general
concerns:
  properties: [normal, countably-compact]
status: lean
lean: TopologyByExample.GammaTowers.compact_successor_criterion
---
## Statement

There is a [countably compact](../properties/countably-compact.md)
[$\gamma\mathbb N$-space](../families/gamma-towers/index.md)
with a normal successor subspace if and only if
[$\mathfrak t=\aleph_1$](../axioms/tower-number-aleph-one.md)
and [an uncountable $Q$-set exists](../axioms/uncountable-q-set.md).

## Proof

*Sufficiency.* The [initial Franklin–Rajagopalan chain](gamma-tower-initial.md)
is [hitting](../families/gamma-towers/results/realisable.md)
because $\mathfrak t=\aleph_1$.
[Stretch](../families/gamma-towers/results/stretch.md) it along
[branches from the $Q$-set](gamma-tower-branches.md).
The result has a [normal successor subspace](../families/gamma-towers/results/stretch-normal.md)
and [remains hitting](../families/gamma-towers/results/stretch-hitting.md),
hence gives a [countably compact space](../families/gamma-towers/results/countably-compact.md).

*Necessity.* A countably compact example gives a hitting chain,
so the [tower number is $\aleph_1$](../families/gamma-towers/results/least.md).
The [$Q$-set condition](gamma-tower-successor-q.md) follows
from normality of the successor subspace. $\blacksquare$
