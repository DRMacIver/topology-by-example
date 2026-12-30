---
name: 'Every fine open cover forces a detour between images'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, path-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.Displacement.cover_obstruction
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
and let $f:K\to K$ be continuous without fixed points. Suppose
[displacement data](planar-displacement-scale.md) $a,R,A$ exist.
Suppose $U$ is an open neighbourhood of $K$ covered by open sets
$V_x\subseteq B(x,R)$ indexed by $x\in K$.

There are $x,y\in K$ with $V_x\cap V_y\ne\varnothing$ such that
$f(x)$ and $f(y)$ cannot be joined by a path in either of
$$
 U\cap B(f(x),a/2),\qquad U\cap B(f(y),a/2).
$$

## Proof

Choose a [smaller neighbourhood](planar-stable-detours.md) $W$
preserving these detours with the allowed radius doubled to $a$.
Since $R\le1$, the cover puts $U$ inside the open unit neighbourhood
of $K$. The [exterior component](planar-exterior-component.md) $E(W)$
has frontier contained in $\overline W\subseteq U$.

Take the [normalised arguments](planar-exterior-arguments.md) outside
$W$. The [overlap obstruction](planar-overlap-obstruction.md) on $E(W)$
gives $z\in\partial E(W)\cap V_x\cap V_y$ where the two arguments
for $f(x)$ and $f(y)$ differ by at least a quarter turn.
Both images are farther than $a$ from $z$, since the displacement
is at least $8a$ and $R\le a/16$. They are also farther than $a$
from the normalising point $o$, since $8a\le\operatorname{diam}K$.
The [sign test](planar-exterior-sign.md) excludes a path in $W$
within distance $a$ of either image. The choice of $W$ rules out
both paths in the statement. $\blacksquare$
