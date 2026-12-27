---
name: Lindelöf modifications of compact subspaces of Alster spaces
kind: general
concerns: {properties: [alster, compact, lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_alster_compact
---
## Statement

Suppose $X$ is [Alster](../properties/alster.md) and every [compact](../properties/compact.md)
subset of $X$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md). Then $X$ has a Lindelöf $G_\delta$
modification.

## Proof

A $G_\delta$ cover of $X$ restricts to a $G_\delta$ cover of
each compact subset. The [subcover criterion](lindelof-gdelta-modification-covers.md)
allows countable selections on each such subset.
The [compact subset test](alster-compact-subset-test-gdelta.md)
gives a countable subcover of $X$. $\blacksquare$
