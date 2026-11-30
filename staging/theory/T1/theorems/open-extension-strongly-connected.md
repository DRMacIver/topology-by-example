---
name: An open extension is strongly connected
kind: transfer
operator: open-extension
clauses:
  - [result.strongly-connected]
status: lean
lean: TopologyByExample.OpenExtension.stronglyConnectedSpace
---
## Statement

$X^{\triangledown}$ is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $f$ be a continuous real function on $X^{\triangledown}$ and $x$ a point. For $\varepsilon > 0$ the set $f^{-1}((f(p) - \varepsilon, f(p) + \varepsilon))$ is an open set containing $p$, so it is the whole space, and $|f(x) - f(p)| < \varepsilon$. So $f(x) = f(p)$. $\blacksquare$
