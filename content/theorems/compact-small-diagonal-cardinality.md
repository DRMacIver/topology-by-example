---
name: A cardinality dichotomy for compact spaces with a small diagonal
kind: general
concerns:
  properties: [compact, small-diagonal, countable, cardinality-less-than-c]
status: lean
lean: TopologyByExample.SmallDiagonal.continuum_le
---
## Statement

An uncountable [compact](../properties/compact.md) space with a
[small diagonal](../properties/small-diagonal.md) has at least
$\mathfrak c$ points.

## Proof

Starting with $F_\varnothing=X$, assign to every finite binary string
$s$ an uncountable closed set $F_s$. To construct its two children,
choose [two uncountable subsets](compact-small-diagonal-splitting.md)
of $F_s$ with disjoint closures and use their closures. Both are
contained in $F_s$.

Along each infinite binary sequence the nested closed sets have a
common point by compactness. Choose one such point for each sequence.
Distinct sequences give distinct points, since at their first
disagreement they enter disjoint children. There are
$2^{\aleph_0}=\mathfrak c$ sequences. $\blacksquare$
