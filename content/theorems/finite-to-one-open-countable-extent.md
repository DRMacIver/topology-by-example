---
name: 'A finite-to-one continuous open surjection from a T₁ Gδ space preserves and reflects countable extent'
kind: general
concerns:
  properties: [countable-extent, countable-spread, gdelta-space, t1]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.extent
---
## Statement

Call a map *finite-to-one* if each of its fibres is finite.
Let $f:X\to Y$ be a finite-to-one continuous open surjection
from a [T₁](../properties/t1.md)
[$G_\delta$ space](../properties/gdelta-space.md).
Then $X$ has [countable extent](../properties/countable-extent.md)
if and only if $Y$ does.

## Proof

Each fibre is finite and therefore discrete in $X$, so
[countable extent passes to the image](discrete-fibres-countable-extent-image.md).

Conversely, assume $Y$ has countable extent. Its points are
closed since $f$ is a quotient map with closed fibres.
It is a [$G_\delta$ space](finite-to-one-open-gdelta-space.md),
so [it has countable spread](countable-extent-t1-gdelta-space-implies-countable-spread.md).
This [lifts to the domain](finite-to-one-open-countable-spread.md)
and [implies countable extent](countable-spread-implies-countable-extent.md).
$\blacksquare$
