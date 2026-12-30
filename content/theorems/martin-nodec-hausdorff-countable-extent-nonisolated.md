---
name: 'If $\mathsf{MA}(\aleph_1)$, a Hausdorff nodec space of countable extent has only countably many nonisolated points'
kind: general
concerns:
  properties: [nodec, t2, countable-extent]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.few
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
In every [Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md), only countably
many points are nonisolated.

## Proof

If uncountably many points were nonisolated, there would be an
[uncountable nowhere dense subset](martin-hausdorff-nonisolated-subset.md).
It would be [closed discrete](nodec-iff-nowhere-dense-discrete.md)
by the nodec property, contradicting countable extent. $\blacksquare$
