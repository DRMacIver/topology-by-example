---
name: "Separating rigid summands: Embeddable in the real line"
kind: transfer
operator: sum
clauses:
- - ~arg1.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg1.embeddable-in-real-line
  - ~arg2.embeddable-in-real-line
  - result.rigid
- - ~arg2.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg2.embeddable-in-real-line
  - ~arg1.embeddable-in-real-line
  - result.rigid
status: lean
lean: TopologyByExample.HomeoGroups.sum_rigid_embeddableInRealLine_separation
---

## Statement

Let $X$ and $Y$ be [rigid](../properties/rigid.md) spaces, with $X$ [connected](../properties/connected.md).
If $Y$ is [embeddable in the real line](../properties/embeddable-in-real-line.md) and $X$ is not, then the
[disjoint sum](../operators/sum.md) $X \sqcup Y$ is rigid. The same holds with the roles of $X$ and
$Y$ exchanged.

## Proof

Let $h$ be a self-homeomorphism of $X \sqcup Y$. The set $h(X)$ is connected, so it lies in one of
the two summands. Suppose that it lies in $Y$. Restricting an embedding of $Y$ in $\mathbb R$ to
$h(X)$ gives an embedding of $h(X)$. So $h(X)$, and with it the homeomorphic space $X$, would be
embeddable in the real line, contrary to the hypothesis. Hence $h(X) \subseteq X$.

The same argument applies to $h^{-1}$ and gives $h^{-1}(X) \subseteq X$, that is,
$X \subseteq h(X)$. So $h(X) = X$, and therefore $h(Y) = Y$. The restrictions of $h$ to $X$ and to $Y$
are now self-homeomorphisms of rigid spaces, so both are the identity, and $h$ is the identity of
$X \sqcup Y$. $\blacksquare$
