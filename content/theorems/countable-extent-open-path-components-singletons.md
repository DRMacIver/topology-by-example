---
name: Singleton path components in spaces of countable extent
kind: general
concerns: {properties: [open-path-components, countable-extent, has-isolated-point]}
status: lean
lean: TopologyByExample.DispersionComponents.extent_singleton_paths
---
## Statement

In a space with [open path components](../properties/open-path-components.md)
and [countable extent](../properties/countable-extent.md) only countably
many path components are singletons.

## Proof

Each path component is clopen, since its complement is a union of other
open path components. The space also has
[open components](open-path-components-implies-open-components.md), so
[only countably many singletons are clopen](countable-extent-open-components-clopen-singletons.md).
$\blacksquare$
