---
name: The closed extension of a nonempty space is not totally separated
kind: transfer
operator: closed-extension
clauses:
  - [~result.totally-separated]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_totallySeparatedSpace
---
## Statement

If $X$ is nonempty, then $X^+$ is not
[totally separated](../properties/totally-separated.md).

## Proof

The space $X^+$ is
[not totally disconnected](closed-extension-not-totally-disconnected.md), so it is
not totally separated, by the theorem that
[totally separated spaces are totally disconnected](totally-separated-implies-totally-disconnected.md).
$\blacksquare$

The condition is needed: the closed extension of the empty space is the one-point
space $\{p\}$, which is totally separated.
