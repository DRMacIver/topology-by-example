---
name: 'Cardinal restrictions on optimal realisation of all triples below the continuum'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
axioms: ['~pseudo-intersection-number-continuum']
status: lean
lean: TopologyByExample.Alpha.RowGraphs.optimal_necessary
---
## Statement

Suppose the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
satisfies $\mathfrak p<\mathfrak c$. Suppose also that every nested
triple $B\subseteq H\subseteq T$ of ideals on $\mathbb N$ containing
the finite sets, possibly full, has an
[optimal realisation](alpha-triple-realization.md) at the nonisolated
point of a countable Hausdorff [almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space.

Then the [bounding and dominating numbers](bounding-dominating-splitting-numbers.md)
satisfy
$$
 \mathfrak p=\mathfrak b<\mathfrak c,\qquad
 \operatorname{cf}(\mathfrak c)\le\mathfrak d,
$$
and if $\mathfrak c$ is [regular](../glossary/ordinal-and-cofinality.md)
then $\mathfrak d=\mathfrak c$.

## Proof

An optimal realisation [displays the triple](alpha-triple-tests.md)
on one disjoint array. Hence the
[necessary conditions for display](alpha-row-remainder.md) give
$\mathfrak p=\mathfrak b$ and $\operatorname{cf}(\mathfrak c)\le\mathfrak d$.
The strict inequality follows from the hypothesis on $\mathfrak p$.
For regular $\mathfrak c$ the second bound becomes
$\mathfrak c\le\mathfrak d$, and
[$\mathfrak d\le\mathfrak c$](bounding-dominating-splitting-numbers.md)
always holds. $\blacksquare$

The [bounds on earlier labels](alpha-scheduled-bounds.md)
give these [cardinal equalities](alpha-scheduled-cardinals.md)
and [universal optimal realisation](alpha-scheduled-realization.md)
with $\mathfrak p<\mathfrak c$.
