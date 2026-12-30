---
name: 'The nonisolated points in a Hausdorff nodec space of countable extent'
kind: general
concerns:
  properties: [nodec, t2, countable-extent]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.few
---
## Statement

Assume [Martin's axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
In every Hausdorff nodec space of countable extent, only countably
many points are nonisolated.

## Proof

If uncountably many points were nonisolated, there would be an
[uncountable nowhere dense subset](martin-hausdorff-nonisolated-subset.md).
It would be [closed discrete](nodec-iff-nowhere-dense-discrete.md)
by the nodec property, contradicting countable extent. $\blacksquare$
