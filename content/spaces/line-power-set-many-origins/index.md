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

The **line with $2^{\mathfrak{c}}$ origins** is the [line with origins](../../families/lines-with-origins/index.md) indexed by $I = \mathcal{P}(\mathbb{R})$. It is the quotient of the disjoint union of copies of $\mathbb{R}$ indexed by $I$, identifying points on different copies exactly when their real coordinates are equal and nonzero. Thus the origin is replaced by one point $0_A$ for each subset $A \subseteq \mathbb{R}$.

## Description

The space has [cardinality $2^{\mathfrak{c}}$](results/cardinality.md): the $2^{\mathfrak{c}}$ origins already give a lower bound, and the disjoint union of the copies of $\mathbb{R}$ gives the same upper bound. Like every member of the family with uncountably many origins, it is [first countable](../../families/lines-with-origins/values/first-countable.md), [separable](../../families/lines-with-origins/values/separable.md) and [locally homeomorphic to the real line](../../families/lines-with-origins/results/locally-homeomorphic-to-the-line.md), while its origins form an uncountable set [without accumulation points](../../families/lines-with-origins/values/not-countable-extent.md), so it is not Lindelöf since [Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md).
