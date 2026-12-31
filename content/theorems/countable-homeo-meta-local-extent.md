---
name: Lindelöfness from countable extent and a countable homeomorphism group under local relative compactness
kind: implication
hypotheses: [countable-homeomorphism-group, meta-lindelof, locally-relatively-compact, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.ExceptionalClosedPoints.lindelof_of_meta_local
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space of
[countable extent](../properties/countable-extent.md)
with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

For each $x$, choose an open neighbourhood with compact closure.
Then $\overline{\{x\}}$ is a closed subset of this compact space,
so it is compact. The [closed point argument](countable-homeo-meta-metacompact-extent.md)
applies. Indeed, every singleton closure either contains a closed point
or meets the finite set of points with indistinguishable partners.
The resulting countable subcover follows from countable extent and
a point-countable open refinement. $\blacksquare$
