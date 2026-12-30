---
name: 'If $\mathsf{MA}(\aleph_1)$, Hausdorff nodec spaces of countable extent with open orbits are countable'
kind: implication
hypotheses: [t2, open-orbits, nodec, countable-extent]
conclusion: countable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.orbits
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md) with
[open orbits](../properties/open-orbits.md) is [countable](../properties/countable.md).

## Proof

There are [only countably many nonisolated points](martin-nodec-hausdorff-countable-extent-nonisolated.md).
They form an open set, since an orbit of a nonisolated point
consists of nonisolated points. Thus the isolated points form a
closed discrete set, countable by the extent bound. $\blacksquare$
