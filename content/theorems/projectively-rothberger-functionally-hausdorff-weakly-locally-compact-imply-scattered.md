---
name: Scatteredness from compact neighbourhoods and projective Rothberger selection
kind: implication
hypotheses: [functionally-hausdorff, weakly-locally-compact, projectively-rothberger]
conclusion: scattered
status: lean
lean: TopologyByExample.ProjectivelyRothberger.scattered_of_weaklyLocallyCompact
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) [functionally Hausdorff](../properties/functionally-hausdorff.md) [projectively Rothberger](../properties/projectively-rothberger.md) space is [scattered](../properties/scattered.md).

## Proof

Given a nonempty subset $A$, take a compact neighbourhood $K$
of a point of $A$. The compact space $K$ is pseudocompact,
so it is [scattered](projectively-rothberger-pseudocompact-injections.md).
Choose an isolated point of $A\cap\operatorname{int}K$.
Since $\operatorname{int}K$ is open, this point remains isolated in $A$. $\blacksquare$
