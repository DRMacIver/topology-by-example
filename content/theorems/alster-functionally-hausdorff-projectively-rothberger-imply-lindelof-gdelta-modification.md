---
name: Projective Rothberger selection in functionally Hausdorff Alster spaces
kind: implication
hypotheses: [functionally-hausdorff, alster, projectively-rothberger]
conclusion: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_projectivelyRothberger
---
## Statement

Every [functionally Hausdorff](../properties/functionally-hausdorff.md) [Alster](../properties/alster.md) space that is [projectively Rothberger](../properties/projectively-rothberger.md) has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

The [pseudocompact subspaces](projectively-rothberger-pseudocompact-injections.md)
are scattered. In particular this holds for all compact subsets,
which [suffices in an Alster space](alster-scattered-compact-subsets-lindelof-gdelta-modification.md). $\blacksquare$
