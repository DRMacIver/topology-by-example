---
name: Fréchet–Urysohn cylinders of CW-complexes
kind: general
concerns:
  properties: [cw-complex, frechet-urysohn, locally-compact, first-countable]
  operators: [product]
  spaces: [unit-interval]
status: lean
lean: TopologyByExample.CWComplexes.cw_frechet_cylinder_iff_locallyCompact
---
## Statement

The cylinder $X\times[0,1]$ of a [CW-complex](../properties/cw-complex.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md) if and only if
$X$ is [locally compact](../properties/locally-compact.md).

## Proof

The interval is not Alexandrov. If the cylinder is Fréchet–Urysohn,
then $X$ has [countable strong fan tightness](product-frechet-forces-strong-fan-tightness.md),
hence countable fan tightness and so
[local compactness](cw-fan-tightness-locally-compact.md).
Conversely, a locally compact CW-complex is
[perfectly normal](cw-complex-implies-perfectly-normal.md) and therefore
[first countable](weakly-locally-compact-perfectly-normal-implies-first-countable.md).
Its cylinder is then first countable as well. $\blacksquare$
