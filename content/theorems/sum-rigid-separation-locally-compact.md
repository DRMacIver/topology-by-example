---
name: "Separating rigid summands: Locally compact"
kind: transfer
operator: sum
clauses:
- - ~arg1.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg1.locally-compact
  - ~arg2.locally-compact
  - result.rigid
- - ~arg2.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg2.locally-compact
  - ~arg1.locally-compact
  - result.rigid
status: lean
lean: TopologyByExample.HomeoGroups.sum_rigid_locallyCompact_separation
---

## Statement

Let $X$ and $Y$ be [rigid](../properties/rigid.md) spaces, with $X$ [connected](../properties/connected.md).
If $Y$ is [locally compact](../properties/locally-compact.md) and $X$ is not, then the
[disjoint sum](../operators/sum.md) $X \sqcup Y$ is rigid. The same holds with the roles of $X$ and
$Y$ exchanged.

## Proof

Let $h$ be a self-homeomorphism of $X \sqcup Y$. The set $h(X)$ is connected, so it lies in one of
the two summands. Suppose that it lies in $Y$. The set $h(X)$ is closed in $X \sqcup Y$, hence in
$Y$, and local compactness passes to closed subspaces: a compact neighbourhood in $Y$ meets a closed
set in a compact neighbourhood in that set. So $h(X)$, and with it the homeomorphic space $X$, would
be locally compact, contrary to the hypothesis. Hence $h(X) \subseteq X$.

The same argument applies to $h^{-1}$ and gives $h^{-1}(X) \subseteq X$, that is,
$X \subseteq h(X)$. So $h(X) = X$, and therefore $h(Y) = Y$. The restrictions of $h$ to $X$ and to $Y$
are now self-homeomorphisms of rigid spaces, so both are the identity, and $h$ is the identity of
$X \sqcup Y$. $\blacksquare$
