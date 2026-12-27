---
name: 'Quasi-H-closedness in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: quasi-h-closed
status: lean
lean: TopologyByExample.NowhereDenseRefinement.quasiHClosed_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [quasi-H-closed](../properties/quasi-h-closed.md)
if and only if $X$ is.

## Proof

Write a refined open cover as
[$(U_i\setminus E_i)_{i\in I}$](nowhere-dense-refinement-difference.md)
with $U_i$ open and $E_i$ nowhere dense in $X$.
If $X$ is quasi-H-closed, finitely many of the $U_i$ have closures
covering $X$. Each of these closures is the
[refined closure](nowhere-dense-refinement-closure.md) of the corresponding
$U_i\setminus E_i$. Conversely apply the refined property to any original
open cover, using the same closure formula with $E_i=\varnothing$. $\blacksquare$
