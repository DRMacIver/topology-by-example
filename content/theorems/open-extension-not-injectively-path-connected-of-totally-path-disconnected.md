---
name: The open extension of a totally path-disconnected space is not injectively path connected
kind: transfer
operator: open-extension
clauses:
  - [~arg1.totally-path-disconnected, ~result.injectively-path-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_injectivelyPathConnectedSpace_of_totallyPathDisconnectedSpace
lean_proof: "fun _ ↦ TopologyByExample.OpenExtension.not_injectivelyPathConnectedSpace_of_totallyPathDisconnectedSpace"
---
## Statement

If $X$ is nonempty and [totally path disconnected](../properties/totally-path-disconnected.md), then its [open extension](../operators/open-extension.md) is not [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Write $X^*$ for the open extension of $X$ and $p$ for the added point, and pick $x_0 \in X$. Suppose for a contradiction that $X^*$ is injectively path connected, and choose an injective continuous path $\gamma : I \to X^*$ from $p$ to $x_0$.

Because $\gamma(0) = p$ and $\gamma$ is injective, $\gamma(t) \in X$ for every $t \in (0, 1]$, and in particular on the closed subinterval $[1/2, 1]$. Since $X$ is an open subspace of $X^*$, restricting $\gamma$ to $[1/2, 1]$ yields a continuous path $s \mapsto \gamma((1 + s)/2)$ in $X$. Because $X$ is totally path disconnected, this path is constant, so $\gamma(1/2) = \gamma(1)$, contradicting injectivity of $\gamma$. Therefore $X^*$ is not injectively path connected. $\blacksquare$
