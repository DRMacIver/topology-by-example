---
name: 'Infinite discrete subsets from uniqueness of sequential limits'
kind: general
concerns:
  properties: [unique-sequential-limits, discrete, finite]
status: lean
lean: TopologyByExample.UniqueSequentialLimitsSpace.infinite_discrete
---
## Statement

In any space with [unique sequential limits](../properties/unique-sequential-limits.md),
every infinite subset contains an infinite [discrete](../properties/discrete.md)
subspace.

## Proof

The space is [$T_1$](unique-sequential-limits-implies-t1.md), so the
[Ginsburg–Sands dichotomy](infinite-t1-discrete-or-cofinite-subspace.md)
gives an infinite discrete or infinite cofinite subspace of the given
subset. In the latter case an injective sequence of points in the
subspace converges to each of its points. This violates uniqueness in
the whole space. $\blacksquare$
