---
name: Vanishing Euler characteristic for disjoint sums
kind: transfer
lean_universe: shared
operator: sum
clauses:
  - [~arg1.euler-characteristic-zero, ~arg2.euler-characteristic-zero, result.euler-characteristic-zero]
  - [~result.euler-characteristic-zero, ~arg2.euler-characteristic-zero, arg1.euler-characteristic-zero]
  - [~result.euler-characteristic-zero, ~arg1.euler-characteristic-zero, arg2.euler-characteristic-zero]
lean_proof: "⟨TopologyByExample.CWComplexes.sum_eulerZero, TopologyByExample.CWComplexes.sum_eulerZero_left, TopologyByExample.CWComplexes.sum_eulerZero_right⟩"
status: lean
lean: TopologyByExample.CWComplexes.sum_eulerZero
---
## Statement

If any two of $X$, $Y$ and their [disjoint sum](../operators/sum.md)
$X \sqcup Y$ have [vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
so does the third.

## Proof

Every singular simplex lands in a single summand by connectedness.
The singular chain complex thus splits as the direct sum of those of the
summands, with boundary maps acting separately. Hence in every degree
$$
H_n(X\sqcup Y;R)\cong H_n(X;R)\oplus H_n(Y;R).
$$
In particular, if any two spaces have finite-dimensional total rational
homology then so does the third. With a common upper bound on the nonzero
degrees, taking alternating sums of rational dimensions gives
$\chi(X\sqcup Y)=\chi(X)+\chi(Y)$, proving the claim. $\blacksquare$
