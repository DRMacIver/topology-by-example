---
name: 'Density and uniformity of the meagre ideal in a measure refinement'
kind: general
concerns:
  properties: [separable, density-at-most-c, second-category]
status: lean
lean: TopologyByExample.MeasureInterval.density_uniformity
references:
  - {source: tall-1976-density-topology, locator: "Theorem 4.13, p. 283", note: "density of the density topology as the least size of a set of full outer measure"}
---
## Statement

Let $X$ be the [measure refinement](measure-traces-closures.md)
of a Lebesgue measurable set of positive finite measure.
The density of $X$ and the least cardinality of a nonmeagre
subset of $X$ are both $\operatorname{non}(\mathcal N)$,
the least cardinality of a subset of $\mathbb R$ of positive
Lebesgue outer measure.

## Proof

Every dense subset of $X$ has
[full outer measure](measure-traces-full-outer-measure.md),
hence is nonmeagre. Every nonmeagre subset of $X$ has
[positive outer measure](measure-traces-null.md), so has at
least $\operatorname{non}(\mathcal N)$ points.

Conversely take $A\subseteq\mathbb R$ of positive outer measure
and cardinality $\operatorname{non}(\mathcal N)$. Since $A$ is
infinite, $A+\mathbb Q$ has the same cardinality. Its intersection
with $X$ is [dense](measure-traces-rational-translates.md),
giving the matching upper bound for both numbers. $\blacksquare$
