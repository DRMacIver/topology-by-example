---
name: An open extension is path connected
kind: transfer
operator: open-extension
clauses:
  - [result.path-connected]
status: lean
lean: TopologyByExample.OpenExtension.pathPreconnectedSpace
---
## Statement

$X^{\triangledown}$ is [path connected](../properties/path-connected.md).

## Proof

Let $x \in X$. The path $\gamma : [0,1] \to X^{\triangledown}$ with $\gamma(t) = x$ for $t < 1$ and $\gamma(1) = p$ is continuous: the preimage of an open set not containing $p$ is empty or $[0,1)$, and the preimage of $X^{\triangledown}$ is $[0,1]$. So every point is joined to $p$ by a path, and any two points are joined by a path through $p$. $\blacksquare$
