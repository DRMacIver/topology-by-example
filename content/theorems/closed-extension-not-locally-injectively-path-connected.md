---
name: The closed extension of a nonempty space is not locally injectively path connected
kind: transfer
operator: closed-extension
clauses:
  - [~result.locally-injectively-path-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_locallyInjectivelyPathConnectedSpace
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ of a nonempty space $X$ is not [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Let $p$ be the added point of $X^+$, and choose $x \in X$ (using that $X$ is nonempty). Every open neighbourhood $V$ of $x$ in $X^+$ contains $p$, and $\{p\}$ is open in $V$. If $\gamma : I \to V$ were an injective continuous map with $\gamma(0) = p$ and $\gamma(1) = x$, then $\gamma^{-1}(\{p\}) = \{0\}$ would be open in $I$, a contradiction. Thus no open neighbourhood of $x$ is injectively path connected. $\blacksquare$

The nonemptiness hypothesis is necessary: the closed extension of the empty space is a one-point space, which is locally injectively path connected.
