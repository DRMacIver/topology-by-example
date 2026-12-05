---
name: Countable spaces are hereditarily Lindelöf
kind: implication
hypotheses: [countable]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.hereditarilyLindelofSpace_of_countable
---
## Statement

Every [countable](../properties/countable.md) space is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Every subset $S$ of a countable space $X$ is countable. Any open cover of $S$
can be refined to a countable subcover by choosing one member of the cover for
each point of $S$, so every subspace of $X$ is Lindelöf. $\blacksquare$
