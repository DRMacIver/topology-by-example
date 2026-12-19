---
name: The countable chain condition bounds the number of singleton path components when path components are open
kind: general
concerns:
  properties: [open-path-components, countable-chain-condition, has-isolated-point]
status: lean
lean: TopologyByExample.DispersionIsolated.countable_singleton_paths
---
## Statement

If a space satisfies the [countable chain condition](../properties/countable-chain-condition.md)
and has [open path components](../properties/open-path-components.md),
then at most countably many path components are singletons.

## Proof

Every singleton path component consists of an isolated point.
There are [at most countably many such points](ccc-countable-isolated-points.md).
$\blacksquare$
