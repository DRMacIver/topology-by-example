---
name: 'If $\mathsf{MA}(\aleph_1)$, Hausdorff nodec spaces of countable extent are σ-discrete'
kind: implication
hypotheses: [t2, nodec, countable-extent]
conclusion: sigma-discrete
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.sigma
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md) is
[$\sigma$-discrete](../properties/sigma-discrete.md).

## Proof

Use one discrete set of all isolated points, together with
[the countably many remaining singletons](martin-nodec-hausdorff-countable-extent-nonisolated.md). $\blacksquare$
