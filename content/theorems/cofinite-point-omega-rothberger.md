---
name: Selecting from ω-covers at a cofinite point
kind: transfer
operator: cofinite-point
clauses:
  - [result.omega-rothberger]
status: lean
lean: TopologyByExample.CofinitePoint.omegaRothberger
---
## Statement

Every [cofinite-point extension](../operators/cofinite-point.md) is
[ω-Rothberger](../properties/omega-rothberger.md).

## Proof

In each inning choose a member of the given $\omega$-cover containing
the new point and all points missed by any earlier choice. This asks for
only finitely many points, since each previous choice has finite complement.
Each point is missed at most once, so any finite set lies in all but
finitely many choices. The choices thus form an $\omega$-cover.
$\blacksquare$
