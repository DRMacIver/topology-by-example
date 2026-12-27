---
name: 'Strong zero-dimensionality in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: strongly-zero-dimensional
status: lean
lean: TopologyByExample.NowhereDenseRefinement.stronglyZeroDimensional_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
if and only if $X$ is.

## Proof

The [real-valued continuous functions](nowhere-dense-refinement-regular-targets.md)
are the same, so the two topologies have the same zero sets.
The [clopen sets](nowhere-dense-refinement-clopen.md) are unchanged too,
so exactly the same clopen separators work. $\blacksquare$
