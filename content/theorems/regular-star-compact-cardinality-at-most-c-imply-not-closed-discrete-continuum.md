---
name: Closed discrete sets in regular star-compact spaces of size at most continuum
kind: implication
hypotheses: [regular, star-compact, cardinality-at-most-c]
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.StarCover.StarCompact.no_closedDiscreteContinuum
---
## Statement

A [regular](../properties/regular.md)
[star-compact](../properties/star-compact.md) space of
[size at most $\mathfrak c$](../properties/cardinality-at-most-c.md)
has no [closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md).

## Proof

An infinite closed discrete set has
[strictly smaller cardinality](regular-star-compact-closed-discrete-bound.md)
than the space and therefore has cardinality less than $\mathfrak c$.
$\blacksquare$
