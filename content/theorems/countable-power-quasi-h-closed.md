---
name: A countable power is quasi-H-closed iff its base is
kind: transfer
operator: countable-power
rule: iff-all
property: quasi-h-closed
status: lean
lean: TopologyByExample.QuasiHClosedSpace.power_iff
---
## Statement

The countable power $X^{\mathbb N}$ is [quasi-H-closed](../properties/quasi-h-closed.md) if and only if $X$ is quasi-H-closed.

## Proof

*From the base to the power.* This is the [product theorem](quasi-h-closed-products.md)
applied to countably many copies of $X$.

*From the power to the base.* The first projection is continuous and surjective, as witnessed
by the constant sequences. Apply [preservation under continuous images](quasi-h-closed-continuous-images.md). $\blacksquare$
