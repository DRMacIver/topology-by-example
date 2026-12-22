---
name: Lindelöfness at a prescribed cardinal for Toronto spaces on well-orders
kind: general
concerns: {properties: [toronto, artinian, hereditarily-connected, t0, lindelof]}
status: lean
lean: TopologyByExample.LowerOrdinal.torontoCardinal_iff
---
## Statement

For each infinite cardinal $\kappa$, there exists a
[Toronto](../properties/toronto.md), [Artinian](../properties/artinian.md),
[hereditarily connected](../properties/hereditarily-connected.md)
[T₀](../properties/t0.md) space of cardinality $\kappa$.
Every such space is [Lindelöf](../properties/lindelof.md) if and only if
$\operatorname{cf}(\kappa)=\aleph_0$.

## Proof

A space with these properties is
[scattered](artinian-t0-implies-scattered.md), hence has the
[lower set topology of a well-order](hereditarily-connected-scattered-well-order.md).
The [Toronto criterion](ordinal-lower-topology-sizes-and-covers.md) forces
the order type to be the least ordinal of cardinality $\kappa$.
Conversely, [this initial ordinal with the lower set topology](initial-ordinal-lower-topology.md)
has all the required properties and is Lindelöf exactly when its cofinality
is countable. $\blacksquare$
