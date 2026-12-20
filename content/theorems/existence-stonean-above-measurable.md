---
name: A Stonean space of size at least a measurable cardinal
kind: general
concerns:
  properties: [stonean, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_stonean
---
## Statement

If a measurable cardinal exists, there is a [Stonean](../properties/stonean.md)
space of [cardinality at least some measurable cardinal](../properties/below-measurable.md).

## Proof

For a set $D$ of measurable cardinality let $X$ be its set of ultrafilters,
with basic open sets $\widehat A=\{u:A\in u\}$ for $A\subseteq D$.
Complementation and finite intersections commute with $A\mapsto\widehat A$,
so the basic sets are clopen and separate points. A basic open cover with
no finite subcover would give a family of complements in $D$ with the
finite intersection property. Any ultrafilter extending that family would
be missed by the cover. This proves compactness.

The principal ultrafilters give a dense copy of $D$, since each nonempty
$\widehat A$ contains the principal ultrafilter at each point of $A$.
The closure of any $A\subseteq D$ in $X$ is $\widehat A$, as every basic
neighbourhood of a point of $\widehat A$ meets $A$. Thus for open $U$ the
closure of $U$ is the closure of $U\cap D$, which is open. $\blacksquare$
