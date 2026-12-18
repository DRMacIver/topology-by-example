---
name: "Small loops and finitely generated homology under unique sequential limits and countable dispersion"
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, finitely-generated-homology]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DispersionCompact.semiSimple_of_fg_homology
---
## Statement

A space $X$ with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if it has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

In particular, $H_1(X;\mathbb Z)$ is finitely generated.
Apply the [first homology criterion](unique-limits-dispersion-first-homology-semilocal.md). $\blacksquare$
