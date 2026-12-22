---
name: Point stabilizers of sums
kind: transfer
operator: sum
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.nontrivial-point-stabilizers, result.nontrivial-point-stabilizers]
  - [~arg2.nontrivial-point-stabilizers, result.nontrivial-point-stabilizers]
  - [arg1.rigid, arg2.rigid, result.nontrivial-point-stabilizers]
  - [~arg1.connected, ~arg2.rigid, ~result.nontrivial-point-stabilizers, arg1.nontrivial-point-stabilizers]
  - [~arg1.rigid, ~arg2.connected, ~result.nontrivial-point-stabilizers, arg2.nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.HomeoGroups.stabilizer_of_sum
lean_proof: >-
  ⟨TopologyByExample.HomeoGroups.sum_stabilizer_left,
  TopologyByExample.HomeoGroups.sum_stabilizer_right,
  (Classical.em (TopologyByExample.RigidSpace X)).elim Or.inl fun hX ↦ Or.inr
    ((Classical.em (TopologyByExample.RigidSpace Y)).elim Or.inl fun hY ↦ Or.inr
      (TopologyByExample.HomeoGroups.sum_stabilizer_of_not_rigid hX hY)),
  fun h k ↦ by let := h; let := k; exact TopologyByExample.HomeoGroups.stabilizer_of_sum,
  fun h k ↦ by let := h; let := k; exact TopologyByExample.HomeoGroups.stabilizer_of_sum_right⟩
---
## Statement

Let $X$ and $Y$ be nonempty spaces.

* If $X$ or $Y$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md),
  so does the [sum](../operators/sum.md) $X\sqcup Y$.
* If neither $X$ nor $Y$ is [rigid](../properties/rigid.md), then $X\sqcup Y$ has nontrivial point
  stabilizers.
* If one summand is rigid, the other is [connected](../properties/connected.md) and
  $X\sqcup Y$ has nontrivial point stabilizers, then so does the connected summand.

## Proof

A homeomorphism of one summand extends to the sum by the identity on the other. Suppose that $X$
has nontrivial point stabilizers. A point of $X$ is fixed by the extension of a homeomorphism of $X$
other than the identity. A point of $Y$ is fixed by every extension from $X$, and $X$ has a
homeomorphism other than the identity as it is nonempty. The argument for $Y$ is the same.

If neither summand is rigid, a point of either summand is fixed by the extension of
a homeomorphism of the other summand which is not the identity.

Finally let $X$ be connected and $Y$ rigid, and let $x\in X$. Take a homeomorphism $h$ of
the sum other than the identity with $h(x)=x$. The connected set $h(X)$ contains $x$, so it meets the
clopen set $X$ and [lies in it](preconnected-subset-clopen.md). The same applies to $h^{-1}$, and hence $h(X)=X$ and
$h(Y)=Y$. Rigidity makes $h$ the identity on $Y$. Its restriction to $X$ is therefore a
homeomorphism other than the identity which fixes $x$. The remaining case follows by exchanging the
summands. $\blacksquare$
