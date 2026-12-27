---
name: Countable powers of Lindelöf Σ-spaces
kind: transfer
operator: countable-power
rule: iff-all
property: lindelof-sigma
status: lean
lean: TopologyByExample.LindelofSigma.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) of a space is a [Lindelöf Σ-space](../properties/lindelof-sigma.md)
if and only if the space itself is a Lindelöf Σ-space.

## Proof

*From the space to the power.* Apply the [countable product theorem](lindelof-sigma-countable-products.md).

*From the power to the space.* The first projection gives a
[continuous surjection](lindelof-sigma-continuous-images.md) onto the space. $\blacksquare$
