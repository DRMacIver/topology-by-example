---
name: 'A countable dispersion set for Hausdorff nodec spaces of countable extent'
kind: implication
hypotheses: [t2, nodec, countable-extent]
conclusion: has-countable-dispersion-set
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.dispersion
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Every Hausdorff nodec space
of countable extent has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Remove the [countable set of nonisolated points](martin-nodec-hausdorff-countable-extent-nonisolated.md).
The remainder is discrete and hence totally disconnected. $\blacksquare$
