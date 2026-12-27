---
name: 'The Urysohn property in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: urysohn
status: lean
lean: TopologyByExample.NowhereDenseRefinement.urysohn_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [Urysohn](../properties/urysohn.md) if and only if $X$ is.

## Proof

Original open neighbourhoods with disjoint closures still work.
Conversely choose basic refined neighbourhoods $U\setminus E$ and
$V\setminus F$ with disjoint closures. By the
[closure formula](nowhere-dense-refinement-closure.md), the original
neighbourhoods $U,V$ already have disjoint closures in $X$. $\blacksquare$
