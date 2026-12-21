---
name: 'Disjoint sums preserve $\alpha_4$'
kind: transfer
operator: sum
rule: all-implies
property: alpha-4
status: lean
lean: TopologyByExample.Alpha.sum_iff
lean_proof: "TopologyByExample.Alpha.sum_iff.mpr ⟨h1, h2⟩"
---
## Statement

If $X$ and $Y$ have [property $\alpha_4$](../properties/alpha-4.md), then
so does their [disjoint sum](../operators/sum.md).

## Proof

For countably infinite sets $S_n$ converging to the same point $p$,
discard the points outside the summand containing $p$. Each set loses
only finitely many points and still converges to $p$ in this summand.
Apply $\alpha_4$ to the remaining sets. The resulting countably infinite
set converges to $p$ in the sum and meets $S_n$ for infinitely many $n$.
$\blacksquare$
