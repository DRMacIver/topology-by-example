---
name: 'An uncountable K-analytic space with only countable compact subsets exists if and only if $\mathfrak b=\aleph_1$'
kind: general
concerns:
  properties: [k-analytic, compact-sets-countable, countable]
  spaces: [scale-with-escape-point]
status: lean
lean: TopologyByExample.ScaleEscape.exists_iff
references:
- source: banakh-bokalo-tkachuk-2020-scattered-compact-sets
  locator: Theorem 4
  note: 'the equivalence of $\omega_1<\mathfrak b$ with the countability of every K-analytic space whose compact subsets are countable'
---
## Statement

There exists an uncountable [K-analytic](../properties/k-analytic.md)
space with [only countable compact subsets](../properties/compact-sets-countable.md)
if and only if [$\mathfrak b=\aleph_1$](../axioms/bounding-number-aleph-one.md).

## Proof

*Necessity.* The [bounding number is at least $\aleph_1$](bounding-number-bounds.md).
If it is larger, [every such K-analytic space is countable](k-analytic-countable-compact-sets-imply-countable-above-aleph-one.md).

*Sufficiency.* Take [a bounding scale with one extra point](../spaces/scale-with-escape-point/index.md).
It is [uncountable](../spaces/scale-with-escape-point/countable.md) and
[K-analytic](../spaces/scale-with-escape-point/k-analytic.md).
When $\mathfrak b=\aleph_1$, its
[compact subsets are countable](../spaces/scale-with-escape-point/compact-sets-countable.md).
$\blacksquare$
