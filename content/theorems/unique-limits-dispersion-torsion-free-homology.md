---
name: "Torsion-free integral homology from countable dispersion and unique sequential limits"
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CurveHomology.dispersion_torsionFree
---
## Statement

A space with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

Every continuous map from a first-countable compact Hausdorff space into $X$
[factors through a compact Hausdorff space of dimension at most one](unique-limits-dispersion-factor.md).
Apply the [compact factorisation criterion](compact-test-curve-homology.md).
$\blacksquare$
