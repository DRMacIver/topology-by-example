---
name: Alster and Rothberger imply a Lindelöf $G_\delta$ modification
kind: implication
hypotheses: [alster, rothberger]
conclusion: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_alster_rothberger
---
## Statement

A space that is both [Alster](../properties/alster.md) and [Rothberger](../properties/rothberger.md) has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

Consider any $G_\delta$ cover. By
[Rothberger selection on compact subsets](rothberger-gdelta-covers-relative.md),
countably many members suffice on each compact subset.
The [compact subset test](alster-compact-subset-test-gdelta.md)
now gives a countable subcover of the whole space, as
[required](lindelof-gdelta-modification-covers.md). $\blacksquare$
