---
name: A product of two spaces of cardinality $\aleph_1$ has cardinality $\aleph_1$
kind: transfer
operator: product
rule: all-implies
property: cardinality-aleph-one
status: lean
lean: TopologyByExample.CardinalityAlephOne.prod
lean_proof: TopologyByExample.CardinalityAlephOne.prod h1 h2
---
## Statement

If $X$ and $Y$ each have [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md),
then so does $X \times Y$.

## Proof

Since $\aleph_1$ is infinite,
$|X \times Y| = \aleph_1 \cdot \aleph_1 = \aleph_1$. $\blacksquare$
