---
name: Every finite T₁ space is linearly orderable
kind: implication
hypotheses: [finite, t1]
conclusion: linearly-orderable
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.finite_t1_linearlyOrderable
---
## Statement

Every [finite](../properties/finite.md) [$T_1$](../properties/t1.md) space is
[linearly orderable](../properties/linearly-orderable.md).

## Proof

A finite $T_1$ space is discrete. Fix any bijection with $\{0, 1, \dots, n - 1\}$ and pull back the
usual linear order. The order topology of a finite linear order is $T_1$ and finite, hence discrete,
so it coincides with the original topology. $\blacksquare$
