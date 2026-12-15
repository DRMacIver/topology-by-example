---
name: The closed extension of a nonempty space is not locally arc connected
kind: transfer
operator: closed-extension
clauses:
  - [~result.locally-arc-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_locallyInjectivelyPathConnectedSpace
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ of a nonempty space $X$ is not [locally arc connected](../properties/locally-arc-connected.md).

## Proof

Let $p$ be the added point of $X^+$, and choose $x \in X$ (using that $X$ is nonempty). Every open neighbourhood $V$ of $x$ in $X^+$ contains $p$, and $\{p\}$ is open in $V$. If $\gamma : I \to V$ were an injective continuous map with $\gamma(0) = p$ and $\gamma(1) = x$, then $\gamma^{-1}(\{p\}) = \{0\}$ would be open in $I$, a contradiction. Thus no open neighbourhood of $x$ is arc connected. $\blacksquare$

The nonemptiness hypothesis is necessary: the closed extension of the empty space is a one-point space, which is locally arc connected.
