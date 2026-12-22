---
name: 'A product of two spaces below every measurable cardinal'
kind: transfer
operator: product
rule: all-implies
property: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.prod
lean_proof: TopologyByExample.BelowMeasurable.prod h1 h2
---
## Statement

If $X$ and $Y$ have [cardinality below every measurable cardinal](../properties/below-measurable.md), then so does their [product](../operators/product.md).

## Proof

Let $\mathcal{U}$ be an ultrafilter on $X \times Y$ closed under countable intersections. The sets $A \subseteq X$ with
$A \times Y \in \mathcal{U}$ form an ultrafilter on $X$ closed under countable intersections, so by hypothesis there is
$x \in X$ with $\{x\} \times Y \in \mathcal{U}$. In the same way there is $y \in Y$ with $X \times \{y\} \in \mathcal{U}$. The
intersection $\{(x, y)\}$ of these sets belongs to $\mathcal{U}$. $\blacksquare$
