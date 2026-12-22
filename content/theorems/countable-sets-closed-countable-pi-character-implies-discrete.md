---
name: Spaces of countable π-character in which countable sets are closed are discrete
kind: implication
hypotheses: [countable-sets-closed, countable-pi-character]
conclusion: discrete
status: lean
lean: TopologyByExample.CountableSetsClosed.discreteTopology_of_countablePiCharacter
cross_ids:
  pi-base: [T000913]
---
## Statement

A space of [countable $\pi$-character](../properties/countable-pi-character.md)
in which [countable sets are closed](../properties/countable-sets-closed.md)
is [discrete](../properties/discrete.md).

## Proof

Suppose $x$ is not isolated and choose a countable local $\pi$-base at $x$.
Each member is nonempty and open, so contains a point other than $x$.
Select one such point from each member. The selected points form a countable
closed set missing $x$. Its complement is an open neighbourhood of $x$
containing no member of the local $\pi$-base, a contradiction. $\blacksquare$
