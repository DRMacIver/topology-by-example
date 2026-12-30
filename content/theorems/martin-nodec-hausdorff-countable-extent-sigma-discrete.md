---
name: 'σ-discreteness of Hausdorff nodec spaces of countable extent under Martin''s axiom'
kind: implication
hypotheses: [t2, nodec, countable-extent]
conclusion: sigma-discrete
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.sigma
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Every Hausdorff nodec space
of countable extent is [$\sigma$-discrete](../properties/sigma-discrete.md).

## Proof

Use one discrete set of all isolated points, together with
[the countably many remaining singletons](martin-nodec-hausdorff-countable-extent-nonisolated.md). $\blacksquare$
