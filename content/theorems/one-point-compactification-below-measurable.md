---
name: 'Adjoining a point keeps the cardinality below every measurable cardinal'
kind: transfer
operator: one-point-compactification
rule: all-implies
property: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.onePoint
lean_proof: TopologyByExample.BelowMeasurable.onePoint h1
---
## Statement

If $X$ has [cardinality below every measurable cardinal](../properties/below-measurable.md), then so does its [one-point compactification](../operators/one-point-compactification.md).

## Proof

Let $\mathcal{U}$ be an ultrafilter on $X \cup \{\infty\}$ closed under countable intersections. If
$\{\infty\} \in \mathcal{U}$, then $\mathcal{U}$ is principal. Otherwise $X \in \mathcal{U}$, and the members of
$\mathcal{U}$ contained in $X$ form an ultrafilter on $X$ closed under countable intersections. This one contains a set
$\{x\}$ by hypothesis, so $\{x\} \in \mathcal{U}$. $\blacksquare$
