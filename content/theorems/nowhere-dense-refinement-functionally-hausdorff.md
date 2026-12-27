---
name: 'Functional Hausdorffness in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: functionally-hausdorff
status: lean
lean: TopologyByExample.NowhereDenseRefinement.functionallyHausdorff_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [functionally Hausdorff](../properties/functionally-hausdorff.md)
if and only if $X$ is.

## Proof

The unit interval is regular, so
[continuous maps into it](nowhere-dense-refinement-regular-targets.md)
are unchanged. They separate the same pairs of points. $\blacksquare$
