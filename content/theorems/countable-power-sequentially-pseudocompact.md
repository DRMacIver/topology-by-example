---
name: 'Sequential pseudocompactness of a countable power'
kind: transfer
operator: countable-power
rule: iff-all
property: sequentially-pseudocompact
status: lean
lean: TopologyByExample.SequentiallyPseudocompactSpace.power_iff
---
## Statement

The countable power $X^{\mathbb N}$ is [sequentially pseudocompact](../properties/sequentially-pseudocompact.md)
if and only if $X$ is.

## Proof

*From the base to the power.* Apply the
[product theorem](sequentially-pseudocompact-products.md).

*From the power to the base.* Each coordinate projection is a
[continuous surjection](sequentially-pseudocompact-dense-images.md). $\blacksquare$
