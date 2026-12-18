---
name: "First homology detects injective circle maps under countable dispersion"
kind: general
concerns: {properties: [unique-sequential-limits, has-countable-dispersion-set, trivial-first-homology], spaces: [circle]}
status: lean
lean: TopologyByExample.DispersionCompact.no_circle_of_vanishing
---
## Statement

If $X$ has [unique sequential limits](../properties/unique-sequential-limits.md),
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and $H_1(X;R)=0$ for some nonzero commutative ring $R$, there is no
continuous injection from the [circle](../spaces/circle/index.md) into $X$.

## Proof

Suppose $f:S^1\to X$ is a continuous injection. The fundamental class
in $H_1(S^1;R)\cong R$ is nonzero but maps to zero. By
[compact support](unique-limits-dispersion-compact-support.md), $f$
factors through a compact Hausdorff space $K$ of dimension at most one
in which this class already vanishes. But the map $S^1\to K$ is still
injective, so it [induces an injection on homology](weak-hausdorff-circle-homology-injection.md),
a contradiction. $\blacksquare$
