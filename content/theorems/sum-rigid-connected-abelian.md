---
name: Adjoining a rigid summand to a connected space with commuting homeomorphisms
kind: transfer
operator: sum
clauses:
  - [~arg1.rigid, ~arg2.connected, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
  - [~arg1.connected, ~arg1.abelian-homeomorphism-group, ~arg2.rigid, result.abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.IndependentProjection.sum_rigid_connected_abelian
lean_proof: >-
  ⟨TopologyByExample.IndependentProjection.sum_rigid_connected_abelian,
   TopologyByExample.IndependentProjection.sum_connected_abelian_rigid⟩
---
## Statement

If $X$ is [rigid](../properties/rigid.md) and $Y$ is
[connected](../properties/connected.md) with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
then the [sum](../operators/sum.md) $X\sqcup Y$ has abelian
homeomorphism group.

## Proof

Use the [criterion for matching clopen subspaces](sum-clopen-match-abelian.md).
Homeomorphisms of each summand commute. Suppose nonempty clopen
subspaces $U\subseteq X$ and $V\subseteq Y$ are homeomorphic.
Every homeomorphism of $U$ extends by the identity to $X$, so $U$
is rigid. Connectedness gives $V=Y$, making $Y$ rigid as well.
Thus every such pair is fixed pointwise by the respective groups,
as required. $\blacksquare$
