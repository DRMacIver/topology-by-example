---
name: A common specialisation for countably many points
kind: general
concerns:
  properties: [countably-compact, ultraconnected]
status: lean
lean: TopologyByExample.PointedContractions.countable_common_specialization
---
## Statement

Let $X$ be [countably compact](../properties/countably-compact.md) and
[ultraconnected](../properties/ultraconnected.md). Every nonempty countable
subset $S \subseteq X$ has a common specialisation, a point $z$ such that
$z \in \overline{\{x\}}$ for each $x \in S$.

## Proof

The singleton closures of the members of $S$ are nonempty closed sets,
so any finite subfamily has nonempty intersection by ultraconnectedness
and induction. If their whole intersection were empty, the complements
would form a countable open cover with no finite subcover. $\blacksquare$
