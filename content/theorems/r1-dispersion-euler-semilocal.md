---
name: "Small loops and vanishing Euler characteristic under preregularity and countable dispersion"
kind: implication
hypotheses: [r1, has-countable-dispersion-set, euler-characteristic-zero]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DispersionCompact.r1_semiSimple_of_euler
---
## Statement

A [preregular](../properties/r1.md) space $X$ with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

The definition of vanishing Euler characteristic requires $H_1(X;\mathbb Q)$
to be finite dimensional.
Apply the [first homology criterion](r1-dispersion-first-homology-semilocal.md). $\blacksquare$
