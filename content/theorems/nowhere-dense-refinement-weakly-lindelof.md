---
name: 'Weak Lindelöfness in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: weakly-lindelof
status: lean
lean: TopologyByExample.NowhereDenseRefinement.weaklyLindelof_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [weakly Lindelöf](../properties/weakly-lindelof.md)
if and only if $X$ is.

## Proof

Suppose $X$ is weakly Lindelöf. Given a refined open cover, write
its members as [differences](nowhere-dense-refinement-difference.md)
$U_i\setminus E_i$ and choose countably many $U_i$ with dense union
in $X$. By [invariance of density](nowhere-dense-refinement-dense.md)
this union is dense in $X^\alpha$ too. Each selected $U_i$ lies in the
[refined closure](nowhere-dense-refinement-closure.md) of $U_i\setminus E_i$,
so the union of the selected differences is dense.

Conversely, an original open cover is still a cover in the refinement
and any dense subunion remains dense in the original topology. $\blacksquare$
