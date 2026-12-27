---
name: 'Connectedness in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: connected
status: lean
lean: TopologyByExample.NowhereDenseRefinement.preconnected_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [connected](../properties/connected.md) if and only if $X$ is.

## Proof

A space is connected exactly when it has no nonempty proper clopen set.
The [clopen sets](nowhere-dense-refinement-clopen.md) are identical. $\blacksquare$
