---
name: Contractibility from the fixed-point property and countable dispersion
kind: implication
hypotheses: [completely-metrizable, locally-connected, fixed-point-property, has-countable-dispersion-set]
conclusion: contractible
status: lean
lean: TopologyByExample.FixedPointProperty.contractible_of_cds
---
## Statement

A [locally connected](../properties/locally-connected.md)
[completely metrizable](../properties/completely-metrizable.md)
space with the [fixed-point property](../properties/fixed-point-property.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [contractible](../properties/contractible.md).

## Proof

The fixed-point property gives nonemptiness and connectedness.
Indeed the identity needs a fixed point, and a separation would allow
us to map each part constantly into the other. The space is
[locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md),
hence path connected. Countable dispersion therefore gives
[separability](dispersion-path-connected-separable.md).
There is [no circle](fixed-point-dispersion-no-circle.md),
so we can [contract along the unique arcs](no-circle-contraction.md).
$\blacksquare$
