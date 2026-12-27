# Homotopically unstable points in arbitrary metric spaces

Negative answers to TBE-OP-4673 and TBE-OP-4674. The equivalence,
construction and obstruction are verified in Lean. Both negative
statements are in `OpenProblems.Resolved.GatePoint`. The ingredients
are in `Spaces.GateRigid`, `Spaces.GateSpace` and the gate theorems.

## A metric cone with restricted heights

Write $P=[0,\infty)^{\mathbb N}$. Use a metrizable space $B$ with a
projection to $P$ and a continuous section. At radius $d>0$ a trunk
point has height $h=1$. At $h<1$ keep a point $b\in B$ projecting to
$x\in P$, subject to $d(1+x_0)\le1$. For $0<h<1$ keep in addition
a finite nonempty system of positive weights on labels $i>x_0$ satisfying
$d(1+i+x_i)\le1$ and $j>x_i$ for each pair of active labels $i<j$.
Normalise the weights to have maximum one. A positive lower bound on
the radius gives a uniform finite upper bound on active labels.
Scale a bounded embedding of $B$ by $d(1-h)$ and the weights by
$d\min(2h,2-2h)$, and record $d$ and $dh$ separately. Radius zero gives
a single apex. Moving toward the apex along radii is always permitted.

The space admits arbitrarily small pushes.
On an annulus $r/2\le d\le r$ all active labels, their corresponding
coordinates and $x_0$ are bounded. Choose a larger label $k$. Move
heights toward the trunk so dependence on $b$ can be cut off near
the trunk. Reduce radii as needed to permit $k$, then change the weights
to concentrate on $k$, move to the trunk and return to a fixed small
radius. The annulus therefore interpolates between the identity and
a constant near the apex. Scaling both maps down to the apex inside
the annulus with a collar outside it produces a small homotopy between
them. The last map misses the apex.

## The obstruction

Suppose a homotopy $G$ starting at the identity avoids the apex at
positive times. Start it at the lower tips $h=0$, $d=1/(1+x_0)$ over
$b$. Throughout the cylinder of tips the output has positive radius.
In particular the height is continuous there. At time one the image
of the apex has positive radius. By continuity choose $R>1$ so that
all tips with $x_0\ge R$ end up with radius strictly greater than
$1/(1+R)$.

The thickening $B$ carries a germ invariant. Starting
on the canonical section over $x$, consider the part of $P\times I$
on which the image lies off the trunk. Here the projection onto $B$
is defined. There is a relatively clopen subset $W$ containing the
whole bottom on which this projection still has parameter $x$.
This uses shrinking loops in $B$ whose winding numbers detect changes
of parameters. Define $z$ to be the output height on $W$, and one
elsewhere. This is continuous. Off the trunk the gluing is clopen,
and at the trunk the original height tends to one. For $x_0\ge R$
the endpoint lies outside $W$ by the radius bound.

Precompose with $y\mapsto x$ given by $x_0=R+y_0+y_1$, $x_1=0$
and $x_i=y_i$ for $i\ge2$. Now $z$ is zero on the bottom and one
on the top. At each point of $z^{-1}(1/2)$ we are inside $W$ and
the weights vary continuously on a neighbourhood, with only finitely
many labels possible there. Some weight is one, and all positive
weights occur at $i>\max(1,y_0,y_1)$. If two occur at $i<j$, then
$j>y_i$. The crossing obstruction rules out precisely this situation by
a finite parity argument on coordinate boxes. Thus the apex has no
instantaneous push, and the equivalence also rules out the retraction.

The integration proof uses the three results with just these
interfaces. No assumption that a crossing time can be chosen
continuously is involved.

This brief was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
