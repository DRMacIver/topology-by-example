---
name: 'The circle case'
status: lean
lean: TopologyByExample.isJordanCurve_juliaSet_iff_isConnected_interior
order: 7
---
## Statement

$J_c$ is a Jordan curve if and only if $J_c$ is locally connected
and $\operatorname{int}K_c$ is nonempty and connected.

## Proof

For a Jordan curve the [simultaneous plane homeomorphism](../../filled-quadratic-julia-sets/results/simultaneous.md)
identifies the interior with the open unit disc, and local connectedness is clear.

Conversely let $U=\operatorname{int}K_c$ be nonempty and connected. Then
$\overline U=K_c$. Indeed every disc meeting $J_c$ must meet $U$. Otherwise
all iterates on that disc would miss two distinct points of $U$, since
$f_c^{-1}(U)=U$. By Montel's theorem they would form a normal family.
A subsequential limit of iterates with exponents tending to infinity
would be identically infinite since the disc meets the open escaping set.
That contradicts the bounded orbit of a point of $J_c$ in the disc.

For $p\in J_c$, the connected set $U$ is dense in $K_c\setminus\{p\}$.
Thus no such $p$ disconnects $K_c$. Now the
[cut point argument](../../filled-quadratic-julia-sets/results/cuts.md)
would produce precisely such a point if the locally connected $J_c$
were not a Jordan curve. $\blacksquare$
