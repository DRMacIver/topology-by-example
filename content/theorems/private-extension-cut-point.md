---
name: Cut points of private extensions
kind: transfer
operator: private-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.connected, ~arg1.t1, result.has-cut-point]
status: lean
lean: TopologyByExample.PrivateExtension.hasCutPoint
lean_proof: >-
  fun h k ↦ by let := h; let := k; exact TopologyByExample.PrivateExtension.hasCutPoint
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ of a nonempty
[connected](../properties/connected.md) [$T_1$](../properties/t1.md) space $X$
[has a cut point](../properties/has-cut-point.md).

## Proof

The space $P(X)$ [is connected](private-extension-connected.md). Let $x\in X$ have leaves $x_0$ and $x_1$. The set
$\{x_0\}$ is open. The set $P(X)\setminus\{x,x_0\}$ is also open. Indeed its trace on $X$ is
$X\setminus\{x\}$, which is open as $X$ is $T_1$, and it contains both leaves of every point of
that trace. It is nonempty because it contains $x_1$. These two disjoint sets cover
$P(X)\setminus\{x\}$, which is therefore disconnected. $\blacksquare$
