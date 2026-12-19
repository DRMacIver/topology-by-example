---
name: Selection on free groups and fan tightness of the pointwise function space
kind: general
concerns:
  properties: [completely-regular, menger, rothberger, countable-fan-tightness, countable-strong-fan-tightness]
  operators: [free-topological-group, free-abelian-topological-group, pointwise-function-space]
status: lean
lean: TopologyByExample.freeGroups_and_fanTightness
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md).
The following conditions are equivalent.

1. Every finite power of $X$ is [Menger](../properties/menger.md).
2. The [free topological group](../operators/free-topological-group.md) $F(X)$ is Menger.
3. The [free abelian topological group](../operators/free-abelian-topological-group.md) $A(X)$ is Menger.
4. The real [pointwise function space](../operators/pointwise-function-space.md)
   $C_p(X)$ has [countable fan tightness](../properties/countable-fan-tightness.md).

The equivalence also holds with [Rothberger](../properties/rothberger.md)
in the first three conditions and
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
in the fourth.

## Proof

For finite selections, [the power condition](omega-selection-powers.md)
is equivalent to $X$ being $\omega$-Menger. This characterises the Menger
property of [$F(X)$](free-topological-group-menger.md) and
[$A(X)$](free-abelian-topological-group-menger.md), as well as
[fan tightness of $C_p(X)$](pointwise-function-space-real-fan-tightness.md).

For single selections, the same arguments identify the power condition
and strong fan tightness with the $\omega$-Rothberger property of $X$.
The [free group](free-topological-group-rothberger.md) and
[free abelian group](free-abelian-topological-group-rothberger.md)
then give the two remaining equivalents. $\blacksquare$

## Examples

Compare the [Lindelöf and countable tightness equivalence](free-groups-and-pointwise-tightness.md).
The [rationals](../spaces/cp-rationals/index.md) satisfy both selection
conditions on finite powers, the [interval](../spaces/cp-unit-interval/index.md)
only the Menger condition, and [Baire space](../spaces/cp-baire-space/index.md)
neither.
