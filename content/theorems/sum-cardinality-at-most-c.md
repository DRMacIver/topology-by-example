---
name: A disjoint sum has cardinality at most the continuum iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: cardinality-at-most-c
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_sum_iff
---
## Statement

$X \sqcup Y$ has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) if
and only if $X$ and $Y$ both have cardinality at most $\mathfrak{c}$.

## Proof

$|X \sqcup Y| = |X| + |Y|$. Since $\mathfrak{c} + \mathfrak{c} = \mathfrak{c}$, we have
$|X| + |Y| \le \mathfrak{c}$ if and only if $|X| \le \mathfrak{c}$ and $|Y| \le \mathfrak{c}$.
$\blacksquare$
