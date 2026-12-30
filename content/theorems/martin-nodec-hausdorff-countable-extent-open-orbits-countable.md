---
name: 'Countability from open orbits, countable extent and the Hausdorff nodec conditions'
kind: implication
hypotheses: [t2, open-orbits, nodec, countable-extent]
conclusion: countable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.orbits
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. Every Hausdorff nodec space
of countable extent with [open orbits](../properties/open-orbits.md)
is countable.

## Proof

There are [only countably many nonisolated points](martin-nodec-hausdorff-countable-extent-nonisolated.md).
They form an open set, since an orbit of a nonisolated point
consists of nonisolated points. Thus the isolated points form a
closed discrete set, countable by the extent bound. $\blacksquare$
