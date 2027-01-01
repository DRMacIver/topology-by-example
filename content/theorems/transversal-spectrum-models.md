---
name: 'Hypotheses giving each of the three joint spectra'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.cases
---
## Statement

Each of the [three possible sets of profiles](transversal-profile-cases.md)
is obtained under a hypothesis consistent relative to ZFC.

| Hypothesis | Number | Rows omitted from the [table](transversal-eleven-profiles.md) |
| --- | --- | --- |
| [Laver principles](../axioms/laver-principles.md) | 9 | 2 and 3 |
| [Cohen trace hypothesis](../axioms/cohen-row-traces.md) | 10 | 2 |
| [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md) | 11 | None |

## Proof

The implications follow from the [Laver bound](transversal-profile-bounds.md),
the [ten-profile theorem](transversal-ten-profiles.md) and
[realisation under $\mathfrak p=\mathfrak c$](transversal-eleven-profiles.md).
For the first case the [counting formula](transversal-spectrum.md)
identifies the two omitted rows.

The first hypothesis holds in the [Laver model](laver-model.md)
and the second in the [extension adding $\aleph_2$ Cohen reals](cohen-row-traces-extension.md)
over a model of GCH. Order the finite intersections of a countable
family with the strong finite intersection property by reverse
inclusion. They have an [infinite pseudointersection](diagonal-pseudo-intersection.md).
Thus $\aleph_1\le\mathfrak p$. Together with
[$\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md)
and [$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md) this gives
the last hypothesis under [CH](../axioms/ch.md). $\blacksquare$

One can [keep seven cardinal values fixed](transversal-reading-matched.md)
while realising all three alternatives in different models.
