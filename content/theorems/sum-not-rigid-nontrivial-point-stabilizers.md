---
name: 'The sum of two spaces that are not rigid has nontrivial point stabilizers'
kind: transfer
operator: sum
clauses:
- - arg1.rigid
  - arg2.rigid
  - result.nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.nontrivial_stabilizers_sum
lean_proof: '(Classical.em (TopologyByExample.RigidSpace X)).imp id fun hX ↦ (Classical.em (TopologyByExample.RigidSpace Y)).imp id fun hY ↦ TopologyByExample.nontrivial_stabilizers_sum hX hY'
---
## Statement

If neither $X$ nor $Y$ is [rigid](../properties/rigid.md), then the [disjoint sum](../operators/sum.md) $X \sqcup Y$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Let $f$ and $g$ be homeomorphisms of $X$ and $Y$ other than the identity. The homeomorphism $\mathrm{id}_X \sqcup g$ fixes every
point of $X$, the homeomorphism $f \sqcup \mathrm{id}_Y$ fixes every point of $Y$, and neither is the identity. $\blacksquare$
