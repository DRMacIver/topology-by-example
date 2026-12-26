---
name: Connected quasi-regular spaces with isolated points are singletons
kind: implication
hypotheses: [connected, has-isolated-point, quasi-regular]
conclusion: subsingleton
status: lean
lean: TopologyByExample.QuasiRegularSpace.subsingleton
---
## Statement

A [connected](../properties/connected.md) [quasi-regular](../properties/quasi-regular.md) space
with an [isolated point](../properties/has-isolated-point.md) has [at most one point](../properties/subsingleton.md).

## Proof

The singleton of the isolated point is [clopen](quasi-regular-clopen-singletons.md)
and nonempty. Connectedness forces it to be the entire space. $\blacksquare$
