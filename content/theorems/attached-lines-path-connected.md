---
name: 'Attaching lines preserves path connectedness'
kind: transfer
operator: attached-lines
rule: all-implies
property: path-connected
status: lean
lean: TopologyByExample.AttachedLines.pathConnected
---
## Statement

If $X$ is [path connected](../properties/path-connected.md), then the space with
[attached lines](../operators/attached-lines.md) $L(X)$ is path connected.

## Proof

Move down the first line to its origin, follow a path in the zero
section to the origin of the second line, then follow that line to
the desired point. $\blacksquare$
