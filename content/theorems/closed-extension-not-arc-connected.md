---
name: The closed extension of a nonempty space is not arc connected
kind: transfer
operator: closed-extension
clauses:
  - [~result.arc-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_injectivelyPathConnectedSpace
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ of a nonempty space $X$ is not [arc connected](../properties/arc-connected.md).

## Proof

Let $p$ be the added point of $X^+$, and choose a point $x \in X$ (using that $X$ is nonempty). Because $\{p\}$ is open in $X^+$, if $\gamma : I \to X^+$ were an injective continuous map with $\gamma(0) = p$ and $\gamma(1) = x$, then $\gamma^{-1}(\{p\}) = \{0\}$ would be open in $I$, a contradiction. $\blacksquare$

The nonemptiness hypothesis is necessary: the closed extension of the empty space is a one-point space, which is arc connected.
