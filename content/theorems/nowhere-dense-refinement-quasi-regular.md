---
name: 'Quasi-regularity in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: quasi-regular
status: lean
lean: TopologyByExample.NowhereDenseRefinement.quasiRegular_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [quasi-regular](../properties/quasi-regular.md) if and only if $X$ is.

## Proof

Suppose $X$ is quasi-regular. Every nonempty refined open set contains
a nonempty original open set, hence the original closure of some
nonempty original open set. Its refined closure is contained there too.

Conversely, suppose $X^\alpha$ is quasi-regular. Each nonempty original
open set contains the refined closure of a nonempty basic open set
$V\setminus E$. This is the [original closure of $V$](nowhere-dense-refinement-closure.md),
as required. $\blacksquare$
