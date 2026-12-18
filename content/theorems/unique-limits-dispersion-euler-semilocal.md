---
name: "Small loops and vanishing Euler characteristic under unique sequential limits and countable dispersion"
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, euler-characteristic-zero]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DispersionCompact.semiSimple_of_euler
---
## Statement

A space $X$ with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

The definition of vanishing Euler characteristic requires $H_1(X;\mathbb Q)$
to be finite dimensional.
Apply the [first homology criterion](unique-limits-dispersion-first-homology-semilocal.md). $\blacksquare$
