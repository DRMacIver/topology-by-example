---
name: "Vanishing of higher integral homology from countable dispersion and unique sequential limits"
kind: general
concerns: {properties: [unique-sequential-limits, has-countable-dispersion-set, torsion-free-homology]}
status: lean
lean: TopologyByExample.CurveHomology.dispersion_higher
---
## Statement

For any space $X$ with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md),
$H_i(X;\mathbb Z)=0$ for every $i\ge 2$.

## Proof

Apply the [compact test](compact-test-curve-homology.md) using the
[quotient by equal images](unique-limits-dispersion-factor.md) of
each map from a first-countable compact Hausdorff space. $\blacksquare$
