---
name: Density in semiregular spaces of countable spread and countable tightness
kind: implication
hypotheses: [countable-spread, semiregular, countable-tightness]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.SpreadDensity.semiregular_tight
lean_proof: "@TopologyByExample.SpreadDensity.semiregular_tight X t h1 h2 h3"
---
## Statement

Every [semiregular](../properties/semiregular.md) space of
[countable spread](../properties/countable-spread.md) and
[countable tightness](../properties/countable-tightness.md) has
[density at most the continuum](../properties/density-at-most-c.md).

## Proof

For each $x\in X$ put $B_x=\{x\}$ in the
[density criterion](countable-spread-exteriors-density.md).
Semiregularity gives every point outside $\overline{B_x}$ a regular
open neighbourhood contained in $X\setminus\overline{B_x}$.
If a regular open set $U$ misses $x$, then
$x\notin\operatorname{int}\overline U$, so $x$ lies in the closure
of $X\setminus\overline U$. By countable tightness it lies in the
closure of a countable subset of this exterior. $\blacksquare$
