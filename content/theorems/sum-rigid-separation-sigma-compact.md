---
name: "Separating rigid summands: σ-compact"
kind: transfer
operator: sum
clauses:
- - ~arg1.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg1.sigma-compact
  - ~arg2.sigma-compact
  - result.rigid
- - ~arg2.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg2.sigma-compact
  - ~arg1.sigma-compact
  - result.rigid
status: lean
lean: TopologyByExample.HomeoGroups.sum_rigid_sigmaCompact_separation
---

## Statement

Let $X$ and $Y$ be [rigid](../properties/rigid.md) spaces, with $X$ [connected](../properties/connected.md).
If $Y$ is [σ-compact](../properties/sigma-compact.md) and $X$ is not, then the
[disjoint sum](../operators/sum.md) $X \sqcup Y$ is rigid. The same holds with the roles of $X$ and
$Y$ exchanged.

## Proof

Let $h$ be a self-homeomorphism of $X \sqcup Y$. The set $h(X)$ is connected, so it lies in one of
the two summands. Suppose that it lies in $Y$. The set $h(X)$ is closed in $Y$. If
$Y = \bigcup_m C_m$ with each $C_m$ compact, then $h(X)$ is the union of the compact sets
$C_m \cap h(X)$. So $h(X)$, and with it the homeomorphic space $X$, would be σ-compact, contrary to
the hypothesis. Hence $h(X) \subseteq X$.

The same argument applies to $h^{-1}$ and gives $h^{-1}(X) \subseteq X$, that is,
$X \subseteq h(X)$. So $h(X) = X$, and therefore $h(Y) = Y$. The restrictions of $h$ to $X$ and to $Y$
are now self-homeomorphisms of rigid spaces, so both are the identity, and $h$ is the identity of
$X \sqcup Y$. $\blacksquare$
