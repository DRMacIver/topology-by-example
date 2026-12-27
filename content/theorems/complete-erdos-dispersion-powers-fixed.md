---
name: 'Fixed points on powers of the complete Erdős dispersion space'
kind: general
status: lean
lean: TopologyByExample.HomogeneousSigma.erdos_power_fixed
concerns:
  properties: [fixed-point-property]
---
## Statement

Every power of the
[complete Erdős dispersion space](../spaces/complete-erdos-dispersion-space/index.md)
has the fixed-point property.

## Proof

The [fixed-point argument for the factor](../spaces/complete-erdos-dispersion-space/fixed-point-property.md)
shows that every continuous self-map moving its dispersion point is
constant. The space is metrizable, hence $T_1$. Apply the
[distinguished point theorem](fixed-points-powers-constant-if-moved.md). $\blacksquare$
