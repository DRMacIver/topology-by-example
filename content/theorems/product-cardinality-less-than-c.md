---
name: Finite products preserve cardinality smaller than continuum
kind: transfer
operator: product
rule: all-implies
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.prod_less
lean_proof: TopologyByExample.ExactCardinalityTransfers.prod_less h1 h2
---
## Statement

The product of two spaces each of
[cardinality smaller than $\mathfrak{c}$](../properties/cardinality-less-than-c.md)
has cardinality smaller than $\mathfrak{c}$.

## Proof

If both spaces are finite, their product is finite and therefore has cardinality
smaller than $\mathfrak{c}$. Otherwise, at least one factor is infinite, so
$|X \times Y| \le \max\{|X|, |Y|\} < \mathfrak{c}$. $\blacksquare$
