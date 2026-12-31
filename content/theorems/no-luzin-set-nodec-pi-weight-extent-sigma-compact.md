---
name: 'Without Luzin sets, nodec spaces of countable π-weight and extent are σ-compact'
kind: implication
hypotheses: [countable-pi-weight, nodec, countable-extent]
conclusion: sigma-compact
axioms: [~exists-luzin-set]
status: lean
lean: TopologyByExample.NodecObstruction.sigmaCompact
---
## Statement

Assume [there is no Luzin set](../axioms/exists-luzin-set.md).
Every [nodec](../properties/nodec.md) space of
[countable π-weight](../properties/countable-pi-weight.md)
and [countable extent](../properties/countable-extent.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

There are [countably many classes of indistinguishable points](no-luzin-set-nodec-quotient.md).
Each class is compact, because any member of a cover meeting the
class covers all of it. $\blacksquare$
