---
name: Projective Rothberger selection excludes Cantor copies
kind: implication
hypotheses: [functionally-hausdorff, projectively-rothberger]
conclusion: ~contains-cantor-set
status: lean
lean: TopologyByExample.ProjectivelyRothberger.not_containsCantorSet
---
## Statement

A [functionally Hausdorff](../properties/functionally-hausdorff.md) [projectively Rothberger](../properties/projectively-rothberger.md) space contains no
[Cantor set](../properties/contains-cantor-set.md).

## Proof

The Cantor set is compact, hence pseudocompact. An embedding would
make it [scattered](projectively-rothberger-pseudocompact-injections.md),
which is [impossible](contains-cantor-set-not-scattered.md). $\blacksquare$
