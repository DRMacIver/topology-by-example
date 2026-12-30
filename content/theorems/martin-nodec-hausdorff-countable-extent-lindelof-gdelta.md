---
name: 'If $\mathsf{MA}(\aleph_1)$, Hausdorff nodec spaces of countable extent have a Lindelöf $G_\delta$ modification'
kind: implication
hypotheses: [t2, nodec, countable-extent]
conclusion: lindelof-gdelta-modification
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.lindelof_modification
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md) has a
[Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

There are [only countably many nonisolated points](martin-nodec-hausdorff-countable-extent-nonisolated.md).
Martin's axiom at $\aleph_1$ gives
[$\mathfrak b>\aleph_1$](martins-axiom-aleph-one-implies-not-bounding-number-aleph-one.md).
Apply the [countable extent criterion](large-bounding-countable-nonisolated-extent-lindelof-gdelta.md). $\blacksquare$
