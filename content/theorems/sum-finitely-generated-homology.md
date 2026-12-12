---
name: A disjoint sum has finitely generated total homology iff both summands do
kind: transfer
lean_universe: shared
operator: sum
rule: iff-all
property: finitely-generated-homology
status: lean
lean: TopologyByExample.CWComplexes.sum_finitelyGeneratedHomology_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has
[finitely generated total homology](../properties/finitely-generated-homology.md) if and only if both $X$ and $Y$ do.

## Proof

Every singular simplex lands in a single summand by connectedness.
The singular chain complex thus splits as the direct sum of those of the
summands, with boundary maps acting separately. Hence in every degree
$$
H_n(X\sqcup Y;R)\cong H_n(X;R)\oplus H_n(Y;R).
$$
A direct sum of two abelian groups is finitely generated exactly when both
groups are, by projecting generators in one direction and combining
generating sets in the other. The sum vanishes above some degree if and
only if both summands do, taking the larger of the two bounds. $\blacksquare$
