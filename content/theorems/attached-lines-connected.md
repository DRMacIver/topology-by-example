---
name: 'Attaching lines preserves connectedness'
kind: transfer
operator: attached-lines
rule: all-implies
property: connected
status: lean
lean: TopologyByExample.AttachedLines.connected
---
## Statement

If $X$ is [connected](../properties/connected.md), then the space with
[attached lines](../operators/attached-lines.md) $L(X)$ is connected.

## Proof

When $X$ is nonempty, its connected zero section meets every attached
line. Their union is connected. If $X$ is empty then so is $L(X)$. $\blacksquare$
