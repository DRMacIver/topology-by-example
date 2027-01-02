---
name: 'Ten and eleven joint profiles at the same values of Cichoń’s diagram'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy, countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.same_diagram
---
## Statement

Take the following two hypotheses, using the
[uniformity](../axioms/meagre-uniformity-aleph-one.md) and
[covering number](../axioms/meagre-covering-aleph-one.md)
of the meagre ideal.

1. The [Cohen trace hypothesis](../axioms/cohen-row-traces.md) and
   $\operatorname{non}(\mathcal M)=\aleph_1$.
2. The [row bounds hypothesis](alpha-scheduled-bounds.md) and
   $\operatorname{non}(\mathcal M)=\aleph_1<\operatorname{cov}(\mathcal M)$.

For each hypothesis there is a closed first-order sentence of set theory
equivalent to it in the ambient universe and satisfied by a countable
transitive model of ZFC. Both hypotheses give [the same cardinal values](alpha-bounds-diagram.md)
throughout Cichoń’s diagram, with
$\mathfrak p=\mathfrak t=\mathfrak h=\mathfrak s=\mathfrak b=\aleph_1<\mathfrak d=\mathfrak r=\mathfrak c=\aleph_2$.

The [joint profiles](transversal-spectrum.md) of the
five $\alpha$-properties and the [full](../properties/full-transversal-dichotomy.md)
and [partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies distinguish these hypotheses, as does the
[tall $F_\sigma$ ideal](alpha-row-blocks.md)
$\mathrm{ED}_{\mathrm{fin}}$. This ideal consists of sets with a
uniform bound on their intersection sizes with successive blocks of
sizes $1,2,3,\ldots$.

* Under the first hypothesis exactly the [ten profiles](transversal-ten-profiles.md)
  omitting the first $\alpha$-gap occur. No [converging array](alpha-triple-tails.md),
  even with overlapping rows, has $\mathrm{ED}_{\mathrm{fin}}$ as its
  cofinite row ideal. Thus [universal optimal realisation](alpha-scheduled-realization.md) fails.
* Under the second all rows of the [table of eleven](transversal-eleven-profiles.md)
  occur. Every nested triple of [ideals on $\mathbb N$](transversal-single-ideal.md),
  allowing the full ideal, admits an
  [optimal realisation](alpha-scheduled-timing.md) at the unique
  nonisolated point of a countable Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md) space.
  In particular all three entries can equal $\mathrm{ED}_{\mathrm{fin}}$.

## Proof

The sentences and models are supplied by the
[Cohen construction](alpha-bounds-negative.md) and the
[construction of row bounds with both category requirements](alpha-bounds-category.md).
The first hypothesis already specifies the continuum and both
category values. In the second, the [list bounds](alpha-scheduled-cardinals.md)
give $\mathfrak c=\aleph_2$. Thus the
[cardinal calculation](alpha-bounds-diagram.md) applies in both cases.

In the first case apply the [Cohen count](transversal-ten-profiles.md)
and the [obstruction to the block ideal](alpha-row-blocks-cohen.md).
In the second case the [optimal realisation theorem](alpha-scheduled-realization.md)
applies to every triple, in particular to three copies of the
block ideal. It also gives a
[space with $\alpha_{1.5}$ but without $\alpha_1$](alpha-scheduled-first-gap.md).
By the [counting formula](transversal-spectrum.md), this suffices
for all eleven profiles. $\blacksquare$

For a criterion involving only the first two ideals' descriptive complexity
see [realisation using a cofinite scale](alpha-interval-analytic.md).
