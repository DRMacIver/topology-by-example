---
name: 'A sum of two spaces below every measurable cardinal'
kind: transfer
operator: sum
rule: all-implies
property: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.sum
lean_proof: TopologyByExample.BelowMeasurable.sum h1 h2
---
## Statement

If $X$ and $Y$ have [cardinality below every measurable cardinal](../properties/below-measurable.md), then so does their [disjoint sum](../operators/sum.md).

## Proof

Let $\mathcal{U}$ be an ultrafilter on $X \sqcup Y$ closed under countable intersections. One of the two summands
belongs to $\mathcal{U}$. The members of $\mathcal{U}$ contained in it form an ultrafilter on it closed under
countable intersections. This ultrafilter contains a one-point set by hypothesis, which then belongs to $\mathcal{U}$. $\blacksquare$
