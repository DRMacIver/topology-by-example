---
name: "Separating rigid summands: Totally path disconnected"
kind: transfer
operator: sum
clauses:
- - ~arg1.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg1.totally-path-disconnected
  - ~arg2.totally-path-disconnected
  - result.rigid
- - ~arg2.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg2.totally-path-disconnected
  - ~arg1.totally-path-disconnected
  - result.rigid
status: lean
lean: TopologyByExample.HomeoGroups.sum_rigid_totallyPathDisconnected_separation
---

## Statement

Let $X$ and $Y$ be [rigid](../properties/rigid.md) spaces, with $X$ [connected](../properties/connected.md).
If $Y$ is [totally path disconnected](../properties/totally-path-disconnected.md) and $X$ is not, then the
[disjoint sum](../operators/sum.md) $X \sqcup Y$ is rigid. The same holds with the roles of $X$ and
$Y$ exchanged.

## Proof

Let $h$ be a self-homeomorphism of $X \sqcup Y$. The set $h(X)$ is connected, so it lies in one of
the two summands. Suppose that it lies in $Y$. A path in $h(X)$ is a path in $Y$, so it is constant.
So $h(X)$, and with it the homeomorphic space $X$, would be totally path disconnected, contrary to
the hypothesis. Hence $h(X) \subseteq X$.

The same argument applies to $h^{-1}$ and gives $h^{-1}(X) \subseteq X$, that is,
$X \subseteq h(X)$. So $h(X) = X$, and therefore $h(Y) = Y$. The restrictions of $h$ to $X$ and to $Y$
are now self-homeomorphisms of rigid spaces, so both are the identity, and $h$ is the identity of
$X \sqcup Y$. $\blacksquare$
