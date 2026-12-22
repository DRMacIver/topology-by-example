---
name: Stabilizers of closed points on invariant summands
kind: general
concerns: {properties: [artinian, has-closed-point, rigid, nontrivial-point-stabilizers]}
status: lean
lean: TopologyByExample.GenericRoot.arm_control
---
## Statement

Let $U$ and $V$ be Artinian spaces with infinite sum $T=U\sqcup V$.
Suppose the summands are [invariant](sum-invariant-action-tests.md),
$U$ has at most one closed point and $V$ is rigid.
For every closed point $t$ of $T$ there is a nonclosed point $a$
of $T$ whose stabilizer fixes $t$.

## Proof

In fact every homeomorphism of the sum fixes all its closed
points. Its restriction to $V$ is the identity and its restriction
to $U$ preserves the set of closed points, of size at most one.
The [closed points form a finite set](artinian-t1-implies-finite.md)
since their subspace is Artinian and T₁. Hence there is a nonclosed
point, and any such point will do. $\blacksquare$
