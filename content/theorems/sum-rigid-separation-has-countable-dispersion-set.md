---
name: "Separating rigid summands: Has a countable dispersion set"
kind: transfer
operator: sum
clauses:
- - ~arg1.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg1.has-countable-dispersion-set
  - ~arg2.has-countable-dispersion-set
  - result.rigid
- - ~arg2.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - arg2.has-countable-dispersion-set
  - ~arg1.has-countable-dispersion-set
  - result.rigid
status: lean
lean: TopologyByExample.HomeoGroups.sum_rigid_hasCountableDispersionSet_separation
---

## Statement

Let $X$ and $Y$ be [rigid](../properties/rigid.md) spaces, with $X$ [connected](../properties/connected.md).
If $Y$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md) and $X$ has none, then the
[disjoint sum](../operators/sum.md) $X \sqcup Y$ is rigid. The same holds with the roles of $X$ and
$Y$ exchanged.

## Proof

Let $h$ be a self-homeomorphism of $X \sqcup Y$. The set $h(X)$ is connected, so it lies in one of
the two summands. Suppose that it lies in $Y$. If $D$ is a countable dispersion set of $Y$, then
$D \cap h(X)$ is countable, and its complement in $h(X)$ is a subspace of $Y \setminus D$, hence
totally disconnected. So $h(X)$, and with it the homeomorphic space $X$, would have a countable
dispersion set, contrary to the hypothesis. Hence $h(X) \subseteq X$.

The same argument applies to $h^{-1}$ and gives $h^{-1}(X) \subseteq X$, that is,
$X \subseteq h(X)$. So $h(X) = X$, and therefore $h(Y) = Y$. The restrictions of $h$ to $X$ and to $Y$
are now self-homeomorphisms of rigid spaces, so both are the identity, and $h$ is the identity of
$X \sqcup Y$. $\blacksquare$
