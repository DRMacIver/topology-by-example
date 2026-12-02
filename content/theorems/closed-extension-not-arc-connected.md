---
name: The closed extension of a nonempty space is not arc connected
kind: transfer
operator: closed-extension
clauses:
  - [~result.arc-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_arcConnectedSpace
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ of a nonempty
space $X$ is not [arc connected](../properties/arc-connected.md).

## Proof

Let $p$ be the added point and choose $x\in X$. The singleton $\{p\}$ is open
in $X^+$. If an injective path from $p$ to $x$ existed, the inverse image of
$\{p\}$ would be $\{0\}$, which is not open in $[0,1]$. This contradicts
continuity. $\blacksquare$
