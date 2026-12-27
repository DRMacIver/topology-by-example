---
name: 'Convergence of intermediate compact sets forces parameter convergence'
status: lean
lean: TopologyByExample.tendsto_parameter_of_tendsto_quadraticJuliaFamily
order: 29
---
## Statement

Suppose nonempty compact sets $A_i$ converge to a nonempty compact set
$A$ in the Hausdorff metric and eventually $J_{c_i}\subseteq A_i\subseteq K_{c_i}$.
Then $c_i$ converges to some $c$ with $J_c\subseteq A\subseteq K_c$.
This holds for nets and in particular for sequences of filled Julia sets.

## Proof

The [family of intermediate compact sets](../../quadratic-julia-sets/results/recovery.md)
is closed, so $A$ is in it. The function recovering the parameter is
continuous on this family. Apply it to the tail of the net. $\blacksquare$
