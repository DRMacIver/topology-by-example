---
name: Countable dispersion in weakly Lindelöf R₀ spaces with open path components
kind: implication
hypotheses: [r0, has-countable-dispersion-set, weakly-lindelof, open-path-components]
conclusion: separable
status: lean
lean: TopologyByExample.DispersionPathDensity.separable_weaklyLindelof
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md) [$R_0$ space](../properties/r0.md)
with [open path components](../properties/open-path-components.md) and
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [separable](../properties/separable.md).

## Proof

The path components form an open cover, so countably many of them
have dense union. Any omitted component would be a nonempty open set
disjoint from this union. Thus there are only countably many components.

Add one point of each component to a countable dispersion set $D$.
Every point not already chosen as a representative is joined by a
path to its representative, so is a
[limit of a sequence in $D$](dispersion-path-sequential-density.md).
The enlarged set is countable and dense. $\blacksquare$
