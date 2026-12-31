---
name: Lindelöfness from countable extent and a countable homeomorphism group in meta-Lindelöf R₀ spaces
kind: implication
hypotheses: [countable-homeomorphism-group, meta-lindelof, r0, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.ExceptionalClosedPoints.lindelof_of_meta_r0
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md)
[$R_0$](../properties/r0.md) space of [countable extent](../properties/countable-extent.md)
with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

In an $R_0$ space each singleton closure is indiscrete, so it is compact.
The [closed point argument](countable-homeo-meta-metacompact-extent.md)
then gives the result. Indeed, every singleton closure either contains
a closed point or meets the finite set of points with indistinguishable
partners. Countable extent and a point-countable open refinement now
suffice to obtain a countable subcover. $\blacksquare$
