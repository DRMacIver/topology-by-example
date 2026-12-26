---
name: 'Countability, metrizability and separation'
status: lean
lean: TopologyByExample.OrbitRepetition.inherited
order: 7
---
## Statement

For each of first countability, second countability, metrizability and
the Hausdorff property, $R(X)$ has the property if and only if $X$ has it.

## Proof

*From the factor.* Each property passes to countable products and then
to subspaces. In the metric case replace each metric by its minimum
with one and take the sum with weights $2^{-n-1}$. Positive weights
distinguish points, the triangle inequalities add, and the uniformly
small tail and continuity of the projections give the product topology.

*To the factor.* Take a [coordinate copy of $X$](free-coordinate.md)
in the nonempty space $R(X)$ and use heredity to subspaces. $\blacksquare$
