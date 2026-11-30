---
name: The closed extension of a nonempty space is not totally disconnected
kind: transfer
operator: closed-extension
clauses:
  - [~result.totally-disconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_totallyDisconnectedSpace
---
## Statement

If $X$ is nonempty, then $X^+$ is not
[totally disconnected](../properties/totally-disconnected.md).

## Proof

The new point $p$ is [dense](closed-extension-point-dense.md) in $X^+$, and $X^+$
has a point other than $p$, since $X$ is nonempty. So $\{p\}$ is not closed, and
$X^+$ is not [T₁](../properties/t1.md). So it is not totally disconnected, by the
theorem that
[totally disconnected spaces are T₁](totally-disconnected-implies-t1.md).
$\blacksquare$

The condition is needed: the closed extension of the empty space is the one-point
space $\{p\}$, which is totally disconnected.
