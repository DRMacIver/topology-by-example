---
name: Nonempty locally countable Baire T₁ spaces have an isolated point
kind: implication
hypotheses: [t1, baire, locally-countable]
conditions: [nonempty]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.isolated_of_baire_locallyCountable
---
## Statement

A nonempty [locally countable](../properties/locally-countable.md)
[Baire](../properties/baire.md) [T₁](../properties/t1.md) space has
[an isolated point](../properties/has-isolated-point.md).

## Proof

Choose a nonempty countable open set $U$. If there were no isolated
points, the complement of each singleton would be dense and open. Taking
the intersection of these complements over the points of $U$ would give
a dense set missing $U$, a contradiction. $\blacksquare$
