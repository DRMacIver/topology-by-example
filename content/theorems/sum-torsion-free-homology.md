---
name: A disjoint sum has torsion-free homology iff both summands do
kind: transfer
lean_universe: shared
operator: sum
rule: iff-all
property: torsion-free-homology
status: lean
lean: TopologyByExample.CWComplexes.sum_torsionFreeHomology_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has
[torsion-free homology](../properties/torsion-free-homology.md) if and only if both $X$ and $Y$ do.

## Proof

Every singular simplex lands in a single summand by connectedness.
The singular chain complex thus splits as the direct sum of those of the
summands, with boundary maps acting separately. Hence in every degree
$$
H_n(X\sqcup Y;R)\cong H_n(X;R)\oplus H_n(Y;R).
$$
An element of the sum is torsion exactly when both coordinates are torsion. $\blacksquare$
