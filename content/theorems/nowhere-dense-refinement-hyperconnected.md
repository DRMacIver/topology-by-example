---
name: 'Hyperconnectedness in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: hyperconnected
status: lean
lean: TopologyByExample.NowhereDenseRefinement.hyperconnected_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [hyperconnected](../properties/hyperconnected.md)
if and only if $X$ is.

## Proof

Hyperconnectedness means every nonempty open set is dense. The
[dense sets](nowhere-dense-refinement-dense.md) coincide, all original
open sets remain open, and each nonempty refined open set contains
a nonempty original open set. $\blacksquare$
