---
name: "Vaughan's question: a separable, first countable, countably compact, regular space that is not normal, in ZFC"
origin: literature
status: open
axioms: [ch, tower-number-aleph-one]
studies: [metrizability-normality-compactness, other-properties]
properties: [first-countable, separable, countably-compact, regular, normal, compact]
combinations:
  - [first-countable, separable, countably-compact, regular, ~normal, ~compact]
lean:
  - declaration: TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff
    statement: "Some space is first countable, separable, countably compact and regular but neither normal nor compact if and only if some space has one of the two combinations of the eleven properties of the study of metrizability, normality and compactness that are first countable, separable, countably compact and regular but neither normal nor compact."
  - declaration: TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowD
    statement: "If a space is Hausdorff, regular, first countable, separable, countably compact and sequentially compact, and is not normal, second countable, Lindelöf, compact or metrizable, then its disjoint sum with the two-point indiscrete space has the same properties except that it is not Hausdorff."
  - declaration: TopologyByExample.Slices.S5.nyikos_separationQuotient
    statement: "If $X$ is first countable, separable, countably compact and regular but not compact, then the quotient of $X$ that identifies points with the same neighbourhoods is first countable, separable, countably compact and Hausdorff, and not compact."
  - declaration: SeparationQuotient.normalSpace_iff
    statement: "A space is normal if and only if the quotient that identifies its points with the same neighbourhoods is normal."
  - declaration: TopologyByExample.Slices.S5.vaughan_separationQuotient
    statement: "If $X$ is first countable, separable, countably compact and regular but not normal, then the quotient of $X$ that identifies points with the same neighbourhoods is first countable, separable, countably compact and Hausdorff, and neither normal nor compact."
  - declaration: TopologyByExample.Slices.S5.exists_vaughan_iff_exists_vaughan_t2
    statement: "Some space is first countable, separable, countably compact and regular but neither normal nor compact if and only if some space is first countable, separable, countably compact and Hausdorff but not normal."
  - declaration: TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff_t2
    statement: "Some space has one of the two combinations of the eleven properties of the study of metrizability, normality and compactness that are first countable, separable, countably compact and regular but neither normal nor compact if and only if some space is first countable, separable, countably compact and Hausdorff but not normal."
  - declaration: TopologyByExample.VaughanSpace.not_normalSpace
    statement: "Vaughan's space is not normal."
  - declaration: TopologyByExample.VaughanSpace.instFirstCountableTopology
    statement: "Vaughan's space is first countable."
  - declaration: TopologyByExample.VaughanSpace.instCountablyCompactSpace
    statement: "Vaughan's space is countably compact."
  - declaration: TopologyByExample.VaughanSpace.not_separableSpace
    statement: "Vaughan's space is not separable."
references:
  - {source: vaughan-1979, locator: "p. 339", note: "statement of the question, and the examples known under additional axioms"}
---
## Statement

Is there, provably in ZFC, a [separable](../properties/separable.md),
[first countable](../properties/first-countable.md),
[countably compact](../properties/countably-compact.md),
[regular](../properties/regular.md) space that is not [normal](../properties/normal.md)?

## What is known

*Reformulations.* The question was originally posed for Hausdorff spaces, and the
question for regular spaces is equivalent. A first countable, countably compact Hausdorff
space is always
[regular](../theorems/first-countable-t2-countably-compact-implies-regular.md), so a
Hausdorff example is a regular one. If $X$ is a Hausdorff example, its disjoint sum with
the [two-point indiscrete space](../spaces/indiscrete-pair/index.md) is a regular example
that is not Hausdorff. Conversely, if $X$ is a regular example, identifying the points of
$X$ that have the same neighbourhoods (its Kolmogorov quotient) gives a first countable,
separable, countably compact Hausdorff space, and this quotient is still not normal, since
[a space is normal if and only if its Kolmogorov quotient is](../theorems/kolmogorov-quotient-normal.md).
No example is compact, since a regular space that is not normal cannot be compact (see
below).

*Without separability.* Without separability the answer is yes in ZFC:
[Vaughan's space](../spaces/vaughan-space/index.md) is first countable, countably compact,
regular and Hausdorff, yet [not normal](../spaces/vaughan-space/normal.md). It is not
separable: it is [ω-bounded](../spaces/vaughan-space/omega-bounded.md) (every countable
set has compact closure) and not compact, whereas
[separable ω-bounded spaces are compact](../theorems/separable-omega-bounded-implies-compact.md).

*Examples under additional axioms.* *Martin's axiom* states that for every partial order
with the countable chain condition and every family of fewer than $\mathfrak{c}$ dense
subsets, there is a filter meeting every set in the family. In the literature, separable
examples are known under additional axioms: under the
[continuum hypothesis](../axioms/ch.md) (due to M. E. Rudin), under the
[diamond principle](../axioms/diamond.md) (Ostaszewski's and Wage's spaces, both
hereditarily separable), and under Martin's axiom together with the negation of the
continuum hypothesis (due to Dahroug), as well as under further set-theoretic assumptions.

When the [tower number is $\aleph_1$](../axioms/tower-number-aleph-one.md), the
[two-sided gap space capturing every infinite set](../spaces/two-sided-gap-capturing/index.md)
is an example. This hypothesis follows from the
[continuum hypothesis](../theorems/ch-implies-tower-number-aleph-one.md) and also from
[$\mathfrak b=\aleph_1$](../theorems/bounding-number-aleph-one-implies-tower-number-aleph-one.md).

*Not known.* Whether any such space exists in ZFC alone is open.

*Relation to Nyikos's problem.* The question is closely related to
[Nyikos's Problem 1](nyikos-problem-1.md), which asks for a separable, first countable,
countably compact Hausdorff space that is not compact. A regular space that is not normal
is not compact, since
[compact spaces are σ-compact](../theorems/compact-implies-sigma-compact.md),
[σ-compact spaces are Lindelöf](../theorems/sigma-compact-implies-lindelof.md), and
[regular Lindelöf spaces are normal](../theorems/regular-lindelof-implies-normal.md). So an
example for this question, passed through its Kolmogorov quotient, answers Nyikos's
problem positively. The converse is not known: an example for Nyikos's problem need not be
non-normal. For instance, the
[Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md), an example
for Nyikos's problem when the [tower number](../axioms/tower-number-aleph-one.md)
satisfies $\mathfrak{t} = \aleph_1$, is
[normal](../spaces/franklin-rajagopalan-space/normal.md).

## Why it matters here

The question decides combinations of properties in
[other properties](../slices/other-properties.md):
first countable, separable, countably compact and regular but neither normal nor compact.
Among the countability, normality, and compactness properties this splits into two combinations, with and without the
Hausdorff property; both are then sequentially compact, and neither second countable,
Lindelöf nor metrizable. A space with either combination is an example for the question,
and every example has one of them. By the results above, an example with one of them gives
an example with the other, so the question is whether ZFC alone realises at least one.
