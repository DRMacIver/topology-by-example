---
name: 'Projectively Hurewicz spaces and the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: projectively-hurewicz
status: lean
lean: TopologyByExample.NowhereDenseRefinement.projectively_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [projectively Hurewicz](../properties/projectively-hurewicz.md)
if and only if $X$ is.

## Proof

Every separable metrizable target is regular. Thus the
[continuous maps to such targets](nowhere-dense-refinement-regular-targets.md)
are unchanged by the refinement. The images tested for the Hurewicz property
are therefore identical. $\blacksquare$
