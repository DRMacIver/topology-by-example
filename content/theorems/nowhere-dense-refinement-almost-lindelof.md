---
name: 'Almost Lindelöfness in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: almost-lindelof
status: lean
lean: TopologyByExample.NowhereDenseRefinement.almostLindelof_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [almost Lindelöf](../properties/almost-lindelof.md)
if and only if $X$ is.

## Proof

For a refined open cover, write its members as
[$U_i\setminus E_i$](nowhere-dense-refinement-difference.md)
with $U_i$ open and $E_i$ nowhere dense in $X$.
The $U_i$ cover $X$, so if $X$ is almost Lindelöf, countably many
original closures $\overline{U_i}$ cover $X$. They equal the
[refined closures](nowhere-dense-refinement-closure.md) of the selected
differences. Conversely apply the refined property to any original
open cover, whose members have unchanged closures. $\blacksquare$
