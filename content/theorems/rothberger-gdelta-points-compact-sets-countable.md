---
name: Rothberger selection and compact subsets
kind: implication
hypotheses: [rothberger, gdelta-points]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.CompactSetsCountable.of_rothberger
---
## Statement

Every [Rothberger](../properties/rothberger.md) space with [$G_\delta$ points](../properties/gdelta-points.md) has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

A compact subset admits a finite subcover from each countable
open cover of the space. Apply the [countable cover criterion](rothberger-gdelta-compact-subsets.md). $\blacksquare$
