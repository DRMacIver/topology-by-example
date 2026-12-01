---
name: Line with $2^{\mathfrak c}$ origins
aliases: ['$2^{\mathfrak c}$-origin line']
family: lines-with-origins
hypothesis: [uncountable]
hypothesis_phrase: $I$ is uncountable
order: 4
witness: {I: "Set ℝ"}
witness_proofs:
  uncountable: TopologyByExample.ManyOriginsCardinality.uncountableOrigins
example: the power set $I=\mathcal P(\mathbb R)$
example_name: the line with $2^{\mathfrak c}$ origins
cross_ids:
  pi-base: S000085
construction: base
lean:
  module: TopologyByExample.Theorems.ManyOriginsCardinality
forms:
  subject: the line with $2^{\mathfrak c}$ origins
---
## Definition

The **line with $2^{\mathfrak c}$ origins** is the [line with origins](../../families/lines-with-origins/index.md) indexed by $I=\mathcal P(\mathbb R)$. It is the quotient of the disjoint union of copies of $\mathbb R$ indexed by $I$, identifying points on different copies exactly when their common real coordinate is nonzero. Thus the origin is replaced by one point $0_A$ for each subset $A\subseteq\mathbb R$.

## Description

Its [cardinality is $2^{\mathfrak c}$](results/cardinality.md): the origins already form a set of that size, and the disjoint union of the sheets gives the same upper bound.
