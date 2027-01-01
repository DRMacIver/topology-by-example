---
name: 'A countable $\alpha_2$ space without $\alpha_{1.5}$ under the Cohen trace hypothesis'
kind: general
concerns:
  properties: [countable, alpha-2, alpha-1-5]
axioms: [cohen-row-traces]
status: lean
lean: TopologyByExample.SetTheory.CohenRowTraces.Hypothesis.example_two
---
## Statement

Under the [Cohen trace hypothesis](../axioms/cohen-row-traces.md)
there is a [countable](../properties/countable.md)
[$\alpha_2$](../properties/alpha-2.md) space which fails
[$\alpha_{1.5}$](../properties/alpha-1-5.md).

## Proof

We have [$\mathfrak b=\aleph_1$](cohen-row-traces-implies-bounding-number-aleph-one.md)
and $\aleph_1<\operatorname{cov}(\mathcal M)\le\mathfrak d$.
For the last inequality, every dominating family yields a cover
of Baire space by meagre sets. For a fixed function $g$, the set
of functions eventually bounded by $g$ is a countable union of
closed sets with empty interior, by fixing a starting position
for the bound.

The [graph construction](alpha-2-without-1-below-dominating.md)
now gives a countable $\alpha_2$ space failing $\alpha_1$. Under
the same hypothesis [$\alpha_{1.5}$ would give $\alpha_1$](cohen-alpha-1-5-implies-alpha-1.md). $\blacksquare$

The [next-element graph space](../spaces/next-element-graphs/index.md)
witnesses this gap assuming just $\mathfrak b=\aleph_1$. Its
[disjoint rows](../spaces/next-element-graphs/alpha-1-5.md)
rule out $\alpha_{1.5}$ directly.

The same separation has a [countable example](alpha-hitting-example.md)
with $\mathfrak b=\mathfrak c=\aleph_2$.
