---
name: 'T₀ C-spaces with a dispersion point are D-spaces'
kind: implication
hypotheses: [t0, has-dispersion-point, c-space]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.vanDouwen_cSpace_dispersion_point
---
## Statement

Every [$T_0$](../properties/t0.md) [$C$-space](../properties/c-space.md)
with a [dispersion point](../properties/has-dispersion-point.md)
is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

The subspace $Z$ of closed points is
[discrete](t0-submetacompact-c-space-implies-van-douwen-d-space.md).
Each point [specialises to a closed point](dispersion-point-t0-closed-specialisations.md).
For $x\in\overline Z$ choose such a specialisation $p$ and take an open
neighbourhood $U$ of $p$ meeting $Z$ only at $p$. Then $x\in U$, so
$x\in\overline{U\cap Z}=\{p\}$. Thus $Z$ is closed.
The neighbourhoods assigned to $Z$ cover all points specialising into
$Z$, hence the entire space. $\blacksquare$
