---
name: The closed extension of a nonempty space is not locally arc connected
kind: transfer
operator: closed-extension
clauses:
  - [~result.locally-arc-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_locallyArcConnectedSpace
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ of a nonempty
space $X$ is not [locally arc connected](../properties/locally-arc-connected.md).

## Proof

Choose $x\in X$ and let $p$ be the added point. Every open neighbourhood $V$
of $x$ contains $p$. The singleton $\{p\}$ is open in $V$. An injective path
in $V$ from $p$ to $x$ would have the nonopen set $\{0\}$ as the inverse image
of $\{p\}$, contradicting continuity. Thus no open neighbourhood of $x$ is
arc connected. $\blacksquare$
