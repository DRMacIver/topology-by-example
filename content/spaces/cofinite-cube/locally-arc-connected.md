---
value: true
status: lean
lean: TopologyByExample.CofiniteCube.locallyArcConnected
---
## Proof

Fix distinct points $p,q$ in a basic open box. In a coordinate $d$ where
they differ use the test $([0,a],[b,1],\varnothing)$ with $0<a<b<1$.
In every other coordinate use its own test. Every test still occurs.

For each coordinate $j$ with assigned test $(L,R,M)$, send $L$ to
$p(j)$ and $R$ to $q(j)$. Send $M$ to a fresh value and the remaining
points injectively to further fresh values. To keep inside the box
choose a real number distinct from the first components of both
endpoint values and of every forbidden value. Use this real number as
the first component of the fresh values, with $*$ for the third set
and the parameter itself for each remaining point. The preimage of
every singleton is closed, including $L\cup R$ if $p(j)=q(j)$.
Thus each coordinate is continuous. Together they define a path
$f$ from $p$ to $q$.

To see that $f$ is an embedding, take an open neighbourhood $U$ of $x$
in $I$. If $0<x<1$, remove the endpoints from $U$ and take $L,R$ to
be the parts of the resulting closed complement to the left and right
of $x$. Use the coordinate for $(L,R,\varnothing)$ and exclude both
endpoint values. This gives an open neighbourhood of $f(x)$ pulling
back inside $U$.

If $x=0$, exclude $q(d)$ in coordinate $d$ to omit $[b,1]$. In a
coordinate for $(\{0\},\{1\},[0,b]\setminus U)$ exclude the value
assigned to the third set. The intersection pulls back inside $U$.
At $x=1$ use $p(d)$ and $[a,1]\setminus U$ instead.

So $[0,1]$ carries the topology induced by $f$. Since $[0,1]$ is Hausdorff,
$f$ is injective, and it is an embedding. Thus every basic
open box is [arc connected](../../properties/arc-connected.md).
The boxes form a neighbourhood basis at every point. $\blacksquare$
