---
name: 'Strong connectedness in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: strongly-connected
status: lean
lean: TopologyByExample.NowhereDenseRefinement.stronglyConnected_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [strongly connected](../properties/strongly-connected.md)
if and only if $X$ is.

## Proof

The [real-valued continuous functions](nowhere-dense-refinement-regular-targets.md)
are unchanged, so they are all constant for one topology exactly when
they are all constant for the other. $\blacksquare$
