---
name: "Lifting homeomorphisms of Kolmogorov quotients"
kind: general
concerns: {operators: [kolmogorov-quotient]}
status: lean
lean: TopologyByExample.QuotientLifts.lift_iff
---
## Statement

A homeomorphism between the [Kolmogorov quotients](../operators/kolmogorov-quotient.md)
of $X$ and $Y$ lifts to a homeomorphism $X\to Y$ if and only if
corresponding fibres have equal cardinalities.

## Proof

A lift must restrict to a bijection of each fibre onto the corresponding
fibre. Conversely, choose such a bijection for each fibre. Their union is
a bijection $X\to Y$ commuting with the projections. Every open set in
either space is the inverse image of an open set of its quotient, since
membership in an open set is constant on each fibre. Hence the bijection
and its inverse are continuous. $\blacksquare$
