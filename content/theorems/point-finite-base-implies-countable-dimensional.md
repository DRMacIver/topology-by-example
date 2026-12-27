---
name: "Dimension of a space with a point-finite base"
kind: implication
hypotheses: [point-finite-base]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.HasPointFiniteBase.countableDimensional
---
## Statement

Every space with a [point-finite base](../properties/point-finite-base.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Group points according to their [rank](point-finite-base-specialisation-rank.md).
Comparable points in a single group are indistinguishable.
Within that group the least open neighbourhood of a point therefore
consists precisely of its indistinguishability class. These neighbourhoods
exist because the space is [Alexandrov](point-finite-base-implies-alexandrov.md).
They partition the group into open sets, each also closed, giving a
clopen base. The countably many groups are thus zero-dimensional. $\blacksquare$
