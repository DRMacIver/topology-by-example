---
name: 'Normality among strongly Choquet subspaces of a measure refinement'
kind: general
concerns:
  properties: [normal, strongly-choquet, discrete]
status: lean
lean: TopologyByExample.MeasureInterval.normal_strong
---
## Statement

In any [measure refinement](measure-traces-closures.md) of a set
of finite outer measure, the following are equivalent for a subspace
$Y$.

1. $Y$ is [normal](../properties/normal.md) and
   [strongly Choquet](../properties/strongly-choquet.md).
2. $Y$ has Lebesgue outer measure zero.
3. $Y$ is [discrete](../properties/discrete.md).

## Proof

*From normality and the game to measure zero.* The
[game criterion](measure-traces-strongly-choquet.md) makes $Y$
Lebesgue measurable. By [normality](measure-traces-normal-inner-null.md)
it contains no Borel set of positive measure. As a measurable set
contains a Borel subset of the same measure, $Y$ is null.

*From nullity to discreteness.* Every null set is
[closed and discrete](measure-traces-null.md).

*From discreteness to normality and the game.* All sets in $Y$
are open and closed, so disjoint closed sets separate themselves.
Replying with the singleton of the marked point wins the game. $\blacksquare$
