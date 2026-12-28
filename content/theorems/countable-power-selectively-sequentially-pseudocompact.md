---
name: 'Selective sequential pseudocompactness of a countable power'
kind: transfer
operator: countable-power
rule: iff-all
property: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.power_iff
---
## Statement

The countable power $X^{\mathbb N}$ is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md)
if and only if $X$ is.

## Proof

*From the base to the power.* Apply the
[product theorem](selectively-sequentially-pseudocompact-products.md).

*From the power to the base.* Each coordinate projection is a
[continuous surjection](selectively-sequentially-pseudocompact-dense-images.md). $\blacksquare$
