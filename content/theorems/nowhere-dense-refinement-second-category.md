---
name: 'Second category in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: second-category
status: lean
lean: TopologyByExample.NowhereDenseRefinement.secondCategory_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is of [second category](../properties/second-category.md)
if and only if $X$ is.

## Proof

The whole space is meagre in itself exactly when it is meagre in
the refinement, by [invariance of meagre sets](nowhere-dense-refinement-meagre.md). $\blacksquare$
