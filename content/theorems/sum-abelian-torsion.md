---
name: Torsion in an abelian homeomorphism group of a sum
kind: transfer
operator: sum
clauses:
  - [~result.abelian-homeomorphism-group, ~arg1.torsion-homeomorphism-group, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.IndependentProjection.torsionHomeomorphismGroup_sum_of_abelian
lean_proof: fun ha hx hy ↦ @TopologyByExample.IndependentProjection.torsionHomeomorphismGroup_sum_of_abelian X Y _ _ ha hx hy
---
## Statement

Suppose that the [sum](../operators/sum.md) $X\sqcup Y$ has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If both summands have
[torsion homeomorphism groups](../properties/torsion-homeomorphism-group.md),
then so does the sum.

## Proof

As in the proof of the [clopen subspace criterion](sum-clopen-match-abelian.md),
the square of every self-homeomorphism preserves both summands.
The [return criterion](sum-torsion-returns.md) therefore applies
with $n=2$. $\blacksquare$
