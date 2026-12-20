---
name: A sum of two rigid spaces has commuting homeomorphisms
kind: transfer
operator: sum
clauses:
  - [~arg1.rigid, ~arg2.rigid, result.abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.IndependentProjection.abelianHomeomorphismGroup_sum_of_rigid
lean_proof: fun hx hy ↦ @TopologyByExample.IndependentProjection.abelianHomeomorphismGroup_sum_of_rigid X Y _ _ hx hy
---
## Statement

If $X$ and $Y$ are [rigid](../properties/rigid.md), then the
[sum](../operators/sum.md) $X\sqcup Y$ has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Both summand groups are trivial. In particular they commute internally
and fix every clopen subspace pointwise. The result follows from the
[criterion for commuting homeomorphisms](sum-clopen-match-abelian.md).
$\blacksquare$
