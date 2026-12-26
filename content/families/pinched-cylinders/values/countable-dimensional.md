---
property: countable-dimensional
value: true
when: [normal, countably-paracompact, countable-dimensional]
status: lean
lean: TopologyByExample.PinchedCylinder.countableDimensional
lean_proof: "TopologyByExample.PinchedCylinder.countableDimensional d"
---
The [real line is countable-dimensional](../../../theorems/embeddable-in-real-line-implies-countable-dimensional.md), so the [product](../../../theorems/product-countable-dimensional-preserves.md) $X\times\mathbb R$ is countable-dimensional. Take a countable cover by zero-dimensional sets. As in the [proof of the covering dimension bound](../results/covering-dimension.md), the cylinder is covered by two closed sets on each of which $q$ is an embedding. Intersect each member of the countable cover with each of the two closed sets and take the images under $q$. This gives a countable cover of $P(d)$ by zero-dimensional sets. $\blacksquare$
