---
name: Four independent choices for second countable coherent core-compact spaces
kind: general
concerns:
  properties: [second-countable, t0, coherent, core-compact, locally-compact, d-space, scott, countable, t-d, compact, baire]
  operators: [sum, open-extension, closed-extension, finite-lower]
  spaces: [finite-lower-query-cylinder, real-line, nat-top-scott]
status: lean
lean: TopologyByExample.QueryCylinder.exists_variants
---
## Statement

Among second countable coherent core-compact $T_0$ spaces which fail
local compactness, fail the [$d$-space axiom](../properties/d-space.md)
and do not have the [Scott topology](../properties/scott.md),
the four properties of countability, $T_D$, compactness and being
Baire can be prescribed independently.

## Proof

*Starting space.* The
[finite lower hyperspace of the cylinder space of finite extension tests](../spaces/finite-lower-query-cylinder/index.md)
is countable, second countable, coherent, core-compact and $T_D$.
It has [a point with no compact neighbourhood](../spaces/finite-lower-query-cylinder/weakly-locally-compact.md),
so it is neither compact nor locally compact. The
[ground space](../spaces/query-cylinder/index.md) is infinite and
nondiscrete since it too [fails weak local compactness](../spaces/query-cylinder/weakly-locally-compact.md).
The criteria for the [Scott topology](finite-lower-scott.md),
[directed completeness](finite-lower-d-space.md) and the
[Baire property](finite-lower-countable-baire.md) therefore exclude
all three for the hyperspace.

*Countability and $T_D$.* For an uncountable example take a
[sum](../operators/sum.md) with the [real line](../spaces/real-line/index.md).
Independently, to lose $T_D$, take a sum with the
[Scott chain $\omega+1$](../spaces/nat-top-scott/index.md).
These choices work by the sum rules for [countability](sum-countable.md)
and [$T_D$](sum-t-d.md). Both extra summands are second countable,
coherent and core-compact. The sum retains
[second countability](sum-second-countable.md),
[coherence](sum-coherent.md) and [core-compactness](sum-core-compact.md).
The original summand still prevents [compactness](sum-compact.md),
[local compactness](sum-locally-compact.md), the
[Baire property](sum-baire.md), the [$d$-space axiom](sum-d-space.md)
and the [Scott topology](sum-scott.md).

*Baire property and compactness.* To make the space Baire, take its
[closed extension](../operators/closed-extension.md), adjoining an
isolated dense point. This [gives the Baire property](closed-extension-baire.md)
while preserving [noncompactness](closed-extension-compact.md).
To make the space compact, take the
[open extension](../operators/open-extension.md), adjoining a point
whose only neighbourhood is the whole space. This
[gives compactness](open-extension-compact.md) and
[keeps the chosen Baire property](open-extension-baire.md).
For both [closed](../operators/closed-extension.md) and
[open](../operators/open-extension.md) extensions the remaining
requirements follow from the corresponding preservation and reflection
laws. In particular [the closed extension](closed-extension-scott.md)
and [the open extension](open-extension-scott.md) can carry the Scott
topology only if the original space does. $\blacksquare$
