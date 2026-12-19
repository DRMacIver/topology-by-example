---
name: Open partitions of weakly Lindelöf spaces
kind: general
concerns: {properties: [weakly-lindelof, open-components, open-path-components]}
status: lean
lean: TopologyByExample.DispersionComponents.weak_partition
---
## Statement

Every locally constant function on a [weakly Lindelöf](../properties/weakly-lindelof.md)
space has countable range. Equivalently, every partition into nonempty
open sets is countable. In particular, there are at most countably many
components if the [components are open](../properties/open-components.md),
and at most countably many path components if the
[path components are open](../properties/open-path-components.md).

## Proof

The nonempty fibres of a locally constant function form an open
partition, and every open partition arises this way by sending each
point to its part. Apply weak Lindelöfness to this cover and select
countably many parts whose union is dense. Any omitted part would
be a nonempty open set disjoint from that union. $\blacksquare$
