---
value: true
status: lean
lean: TopologyByExample.PairCone.aspherical
---
Every continuous map from a metrizable space to $E'$ is
nullhomotopic. Project the added points to $e$. The composite is
continuous by the [sequence argument](../hilbert-cube-pairs-countable-subsets/aspherical.md)
applied to the metrizable space $E$. It contracts in
[$E$](../hilbert-cube-pairs/results/contraction.md) and, viewed
in $E'$, specialises pointwise to the original map.

Now let $p$ be a continuous map from a metrizable space $M$ to the
cone. We can homotope $p$ into $X'$ while fixing its values on
$p^{-1}(X')$. Separate the disjoint closed sets $p^{-1}(X')$ and
$p^{-1}(\{a\})$ by a continuous $u:M\to[0,3]$ taking values zero
and three there respectively. On the closed band $1\le u\le 2$,
$p$ maps into $E'$. Take a contraction of this restricted map in $E'$.
Keep $p$ for $u\le 1$, use the contraction at time $u-1$ on the
band and use its final constant for $u\ge 2$. This continuous
replacement avoids $a$.

Both maps [specialise](semilocally-contractible.md) to the map equal to $p$ for $u<1$ and to $a$
elsewhere. It is continuous since on the closed set $u\ge 1$
all the original values belong to $E'\cup\{a\}$ and specialise to
$a$. This gives a homotopy between the maps relative to $p^{-1}(X')$.
Finally project the replacement into $X'$ by $f$ on $E'$, again
by specialisation.

Apply this to based cubes with basepoint in $X'$. Their boundaries
stay fixed, so the vanishing of the higher groups follows from
[asphericity of $X'$](../hilbert-cube-pairs-countable-subsets/aspherical.md).
Applying the same argument to a singleton joins any other basepoint
to $X'$ by a path, giving the conclusion everywhere. $\blacksquare$
