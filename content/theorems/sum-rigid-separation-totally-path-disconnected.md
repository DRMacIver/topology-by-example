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
If $Y$ is totally path disconnected and $X$ is not totally path disconnected, then $X \sqcup Y$ is rigid.

## Proof

Let $h$ be a homeomorphism of $X \sqcup Y$. The image $h(X)$ is connected and clopen, so it lies in
$X$ or in $Y$. If it lay in $Y$, then $X$ would be homeomorphic to the clopen subspace $h(X)$ of $Y$; the property
passes to a subspace, so $X$ would have it, which it does not. Hence $h(X) \subseteq X$; the same argument for
$h^{-1}$ gives $h(X) = X$ and $h(Y) = Y$, and the restrictions of $h$ to $X$ and $Y$ are homeomorphisms,
hence identities. $\blacksquare$
