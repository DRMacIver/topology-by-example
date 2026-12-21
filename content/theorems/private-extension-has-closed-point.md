---
name: Closed points in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: has-closed-point
status: lean
lean: TopologyByExample.PrivateExtension.hasClosedPoint_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ has
a [closed point](../properties/has-closed-point.md) if and only if $X$ does.

## Proof

The original copy of $X$ is closed because every leaf is isolated.
Its closed singletons are therefore exactly the singletons of the
original copy closed in the extension. No leaf is closed, since its
parent belongs to its closure. $\blacksquare$
