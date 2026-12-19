---
name: "Separating rigid summands: Weakly infinite-dimensional"
kind: transfer
operator: sum
clauses:
- - ~arg1.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg1.weakly-infinite-dimensional
  - ~arg2.weakly-infinite-dimensional
  - result.rigid
- - ~arg2.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg2.weakly-infinite-dimensional
  - ~arg1.weakly-infinite-dimensional
  - result.rigid
status: lean
lean: TopologyByExample.HomeoGroups.sum_rigid_weaklyInfiniteDimensional_separation
---

## Statement

Let $X$ and $Y$ be [rigid](../properties/rigid.md) spaces, with $X$ [connected](../properties/connected.md).
If $Y$ is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md) and $X$ is not, then the
[disjoint sum](../operators/sum.md) $X \sqcup Y$ is rigid. The same holds with the roles of $X$ and
$Y$ exchanged.

## Proof

Let $h$ be a self-homeomorphism of $X \sqcup Y$. The set $h(X)$ is connected, so it lies in one of
the two summands. Suppose that it lies in $Y$. The set $F = h(X)$ is closed in $Y$. Given a sequence
of pairs of disjoint closed subsets of $F$, these sets are closed in $Y$, so there are partitions in
$Y$ between the members of each pair with empty intersection. Their traces on $F$ are partitions in
$F$ with empty intersection. So $h(X)$, and with it the homeomorphic space $X$, would be weakly
infinite-dimensional, contrary to the hypothesis. Hence $h(X) \subseteq X$.

The same argument applies to $h^{-1}$ and gives $h^{-1}(X) \subseteq X$, that is,
$X \subseteq h(X)$. So $h(X) = X$, and therefore $h(Y) = Y$. The restrictions of $h$ to $X$ and to $Y$
are now self-homeomorphisms of rigid spaces, so both are the identity, and $h$ is the identity of
$X \sqcup Y$. $\blacksquare$
