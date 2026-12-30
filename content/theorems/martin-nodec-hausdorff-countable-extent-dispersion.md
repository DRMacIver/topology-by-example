---
name: 'If $\mathsf{MA}(\aleph_1)$, Hausdorff nodec spaces of countable extent have a countable dispersion set'
kind: implication
hypotheses: [t2, nodec, countable-extent]
conclusion: has-countable-dispersion-set
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.dispersion
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md) has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Remove the [countable set of nonisolated points](martin-nodec-hausdorff-countable-extent-nonisolated.md).
The remainder is discrete and hence totally disconnected. $\blacksquare$
