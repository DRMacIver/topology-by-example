---
name: 'Closed specialisations in T₀ spaces with a dispersion point'
kind: general
concerns:
  properties: [has-dispersion-point, t0, has-closed-point]
status: lean
lean: TopologyByExample.closed_specialisation_dispersion_point
---
## Statement

In a [$T_0$](../properties/t0.md) space with a
[dispersion point](../properties/has-dispersion-point.md), every point
specialises to a [closed point](../properties/has-closed-point.md).

## Proof

Write $p$ for a dispersion point. If $\overline{\{x\}}\subseteq\{p\}$,
then $x=p$ is closed. Otherwise take $y\ne p$ in
$\overline{\{x\}}$. Then $\overline{\{y\}}\subseteq\{p,y\}$, since
$y$ and any of its specialisations form a connected pair and
$X\setminus\{p\}$ is totally disconnected. The nonempty finite
closed set $\overline{\{y\}}$ contains a closed point by $T_0$,
and it lies in $\overline{\{x\}}$. $\blacksquare$
