---
name: Density in semi-Hausdorff spaces of countable spread and countable tightness
kind: implication
hypotheses: [countable-spread, semi-hausdorff, countable-tightness]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.SpreadDensity.semiHausdorff_tight
lean_proof: "@TopologyByExample.SpreadDensity.semiHausdorff_tight X t h1 h2 h3"
---
## Statement

Every [semi-Hausdorff](../properties/semi-hausdorff.md) space of
[countable spread](../properties/countable-spread.md) and
[countable tightness](../properties/countable-tightness.md) has
[density at most the continuum](../properties/density-at-most-c.md).

## Proof

Take $B_x=\{x\}$ in the
[density criterion](countable-spread-exteriors-density.md).
Every other point has a regular open neighbourhood omitting $x$.
For any regular open $U$ omitting $x$, we have
$x\notin\operatorname{int}\overline U$. Thus $x$ lies in the closure
of $X\setminus\overline U$, and countable tightness supplies a
countable subset of this exterior with $x$ in its closure. $\blacksquare$
