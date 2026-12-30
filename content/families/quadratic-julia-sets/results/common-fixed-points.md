---
name: 'Common fixed points when the filled Julia set has empty interior'
status: lean
lean: TopologyByExample.PlanarLipschitz.julia_common_iff
order: 63
when: [empty-interior]
---
## Statement

Suppose $K_c$ has empty interior. For any fixed nonempty index set
$I$, membership of $c$ in $M$ is equivalent to the existence of a
common fixed point for every commuting family of nonexpansive
self-maps of $J_c$ indexed by $I$. Here $g$ is *nonexpansive* if
$|g(x)-g(y)|\le|x-y|$ for all $x,y$.

## Proof

Here $J_c=K_c$ [by compactness](../../filled-quadratic-julia-sets/values/compact.md)
and the empty interior assumption. Use
[the criterion on $K_c$](../../filled-quadratic-julia-sets/results/common-fixed-points.md).
$\blacksquare$
