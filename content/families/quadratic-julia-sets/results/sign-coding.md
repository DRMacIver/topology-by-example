---
name: 'Continuous coding through the interval parameter'
status: lean
lean: TopologyByExample.continuous_realJuliaPoint
order: 50
---
## Statement

For real $b\le-2$, let $\pi_b(s)$ be the point of $J_b$ with
weak signs $s\in\{-1,1\}^{\mathbb N}$. Thus
$s_n f_b^n(\pi_b(s))\ge0$ for all $n$. Then
$(b,s)\mapsto\pi_b(s)$ is continuous on
$(-\infty,-2]\times\{-1,1\}^{\mathbb N}$.

## Proof

On this ray the [real orbit bound](../../filled-quadratic-julia-sets/results/real-orbits.md)
gives $K_b=J_b$. A point with the given signs
[exists](../../filled-quadratic-julia-sets/results/signs.md) and is
[unique](../../filled-quadratic-julia-sets/results/sign-separation.md).
Use the [proper projection](../../../spaces/filled-quadratic-julia-graph/results/parameter.md)
$(c,z)\mapsto c$ and the map $(b,s)\mapsto b$. For $((b,s),(c,z))$ in the product of the domain and the
filled graph, each condition $s_n\operatorname{Re} f_c^n(z)\ge0$ is
closed by continuity of coordinate evaluation and of the iterates. Their intersection is closed, so [continuity of the unique
choice](../../../theorems/proper-unique-choice.md) applies. $\blacksquare$
