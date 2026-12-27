---
name: 'Hausdorffness in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: t2
status: lean
lean: TopologyByExample.NowhereDenseRefinement.t2_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [Hausdorff](../properties/t2.md) if and only if $X$ is.

## Proof

Disjoint open neighbourhoods remain open. Conversely, suppose the
distinct points $x,y$ have disjoint refined neighbourhoods
$U\setminus E,V\setminus F$ with $U,V$ originally open and $E,F$
nowhere dense. The open set $U\cap V$ lies in $E\cup F$, so it is
empty. Thus $U,V$ separate $x,y$ in $X$. $\blacksquare$
