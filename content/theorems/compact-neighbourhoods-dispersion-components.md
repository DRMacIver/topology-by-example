---
name: 'Second countability of individual components under countable dispersion'
kind: general
concerns:
  properties: [weakly-locally-compact, has-countable-dispersion-set, r1, second-countable]
status: lean
lean: TopologyByExample.DispersionNetwork.secondComponent
---
## Statement

If an [$R_1$](../properties/r1.md) space has
[compact neighbourhoods](../properties/weakly-locally-compact.md) and a
[countable dispersion set](../properties/has-countable-dispersion-set.md),
each of its connected components is
[second countable](../properties/second-countable.md).

## Proof

Each component is closed, so intersecting compact neighbourhoods with it
gives compact neighbourhoods in the component. It inherits $R_1$, and
the trace of the dispersion set is a dispersion set. Apply the
[connected case](connected-compact-neighbourhoods-dispersion-second-countable.md).
$\blacksquare$
