---
name: 'All positive homology vanishes when the filled set has empty interior'
status: lean
lean: TopologyByExample.subsingleton_singularHomology_juliaSet_of_empty
order: 59
when: [empty-interior]
---
## Statement

If $\operatorname{int}K_c=\varnothing$, then $H_n(J_c;R)=0$ for every
$n\ge1$ and every commutative ring $R$.

## Proof

Since $K_c$ is closed, $J_c=K_c\setminus\operatorname{int}K_c=K_c$.
Apply the [filled set calculation](../../filled-quadratic-julia-sets/results/homology.md). $\blacksquare$
