---
name: 'There are no proper inclusions between filled Julia sets'
status: lean
lean: TopologyByExample.filledJuliaSet_subset_iff
order: 28
---
## Statement

For any $c,b\in\mathbb C$,
$$
 K_c\subseteq K_b\quad\Longleftrightarrow\quad c=b.
$$

## Proof

The inclusion implies $J_c\subseteq K_c\subseteq K_b$.
This [determines the parameter](../../quadratic-julia-sets/results/containment.md).
The converse is immediate. $\blacksquare$
