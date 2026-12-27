---
name: 'Generic equality of the Julia and filled Julia sets'
status: lean
lean: TopologyByExample.MandelbrotBoundary.residual_empty_interior
order: 33
---
## Statement

For a residual set of $c\in B$ the [filled Julia set](../../../families/filled-quadratic-julia-sets/index.md)
$K_c$ has empty interior, so $J_c=K_c$.

## Proof

For a fixed starting point $z$ the condition $z\in K_c$ is closed in $c$.
Indeed the escape test requires $|f_c^n(z)|\le\max(2,|c|)$ for each $n$,
a family of closed conditions. Consequently
[empty interior is a $G_\delta$ condition](../../../theorems/empty-interior-parameters.md)
on $B$. It holds on a dense set. The nonzero parameters whose critical
orbit ends at a fixed point are [dense in $B$](fixed-landing.md),
and the [shrinking argument](../../../families/quadratic-julia-sets/results/strict.md)
gives empty interior at each of them. Since $K_c$ is closed,
$\partial K_c=K_c\setminus\operatorname{int}K_c$. $\blacksquare$
