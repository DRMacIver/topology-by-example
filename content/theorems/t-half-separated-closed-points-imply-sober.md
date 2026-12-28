---
name: 'Sobriety from separation of closed points'
kind: general
concerns:
  properties: [t-half, sober]
status: lean
lean: TopologyByExample.THalfSpace.sober_of_closed_points
---
## Statement

Let $X$ be a [$T_{1/2}$](../properties/t-half.md) space in which any two
distinct closed points have disjoint neighbourhoods. Then $X$ is
[sober](../properties/sober.md).

## Proof

Let $F$ be an irreducible closed set. If $x\in F$ is isolated in $X$,
then every open set meeting $F$ has to meet $\{x\}$ by irreducibility.
Thus $F=\overline{\{x\}}$. Otherwise every point of $F$ is closed by
$T_{1/2}$. Two distinct such points would have disjoint neighbourhoods
meeting $F$, again impossible. Hence $F$ is a singleton.

In both cases the generic point is unique, since each singleton is
open or closed and therefore $X$ is $T_0$. $\blacksquare$
