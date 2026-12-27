---
name: A homotopically unstable apex with no instantaneous deformation
kind: general
concerns:
  properties: [contractible, metrizable, polish]
  spaces: [gate-space, punctured-gate-space]
status: lean
lean: TopologyByExample.Gate.counterexample
---
## Statement

The apex $o$ of the [gate space](../spaces/gate-space/index.md)
$X$ is [homotopically unstable](unstable-point-localization.md).
There is no homotopy $G:X\times I\to X$ starting at the identity
with $G(X\times(0,1])\subseteq X\setminus\{o\}$.

## Proof

The [small deformations](gate-space-small-deformations.md) establish
instability. Suppose $G$ were an instantaneous deformation. Evaluate
it on the lower tips, writing $F(b,t)=G(\operatorname{tip}(b),t)$.
These images have positive radius even at time zero, so their heights
vary continuously.

Where $F$ lies below the trunk we may project it to $B$. At time
zero this gives the identity. By the
[parameter test](rigid-parameter-locus.md), on the cylinder of the
section $s:P\to B$ there is a relatively clopen part $W$ of this
open domain containing the bottom on which the parameter remains
$x$. Set $z(x,t)$ equal to the height of $F(s(x),t)$ on $W$ and
one elsewhere. This is continuous. At a point mapping to the trunk
the original height tends to one, and off the trunk the two pieces
are locally separate.

At time one $G(o,1)$ has positive radius. As $x_0$ grows the tips
over $x$ approach $o$ uniformly, since their radius is $1/(1+x_0)$.
Hence for some $R>1$ all $x$ with $x_0\ge R$ give final radius
strictly larger than $1/(1+R)$. This excludes $(x,1)$ from $W$ by
the radius bound below the trunk. Thus $z(x,1)=1$ there.

Substitute $x=(R+y_0+y_1,0,y_2,y_3,\ldots)$ for $y\in P$.
The new height starts at zero and ends at one. Wherever it equals
$1/2$ we are in $W$, and the scaled weights are continuous there
with finite support and maximum one. Each positive label $i$ exceeds
$\max(1,y_0,y_1)$, and if $i<j$ are positive labels then $j>x_i=y_i$.
This is precisely the configuration excluded by the
[crossing obstruction](crossing-label-obstruction.md).
$\blacksquare$
