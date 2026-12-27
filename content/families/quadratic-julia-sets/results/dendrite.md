---
name: 'The dendrite case'
status: lean
lean: TopologyByExample.dendriteSpace_juliaSet_iff
order: 8
---
## Statement

$J_c$ is a dendrite if and only if it is locally connected and
$\operatorname{int}K_c=\varnothing$.

## Proof

A locally connected $J_c$ cannot be a [Cantor set](cantor.md), so is
[connected](connectedness.md). It is compact and metrizable.
If $K_c$ has empty interior then $J_c=K_c$. Any Jordan curve in this
set would enclose a nonempty open region lying in $K_c$, since the connected
unbounded exterior cannot cross the curve. Thus $J_c$ contains no simple
closed curve and is a dendrite.

Conversely a dendrite is locally connected, so
[$K_c$ is locally connected](../../filled-quadratic-julia-sets/results/local-connectedness.md).
If its interior is nonempty, the boundary of any interior component
is a Jordan curve in $J_c$. Indeed the complement of the interior
in the sphere is the closure of the exterior with infinity added, a locally
connected continuum by the continuous extension of the exterior map.
It has no cut point, since the exterior with infinity added stays connected
and dense after a single deletion. The Jordan boundary theorem for locally
connected plane continua without cut points applies to each complementary
domain. This contradicts the absence of a circle in a dendrite. $\blacksquare$
