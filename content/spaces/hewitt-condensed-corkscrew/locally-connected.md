---
value: false
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.not_locallyConnectedSpace
---
Choose the two disjoint open end neighbourhoods and a central isolated
seed $x$ as in the [disjoint open sets construction](countable-chain-condition.md).
Write $U$ for the resulting open region. Suppose that $V$ is a connected
open neighbourhood of $x$ inside $U$. In copy $\Gamma(x,x)$ the preimage
of $V$ contains a full upper tail. Choose an isolated off-edge plank
point $y$ in a sufficiently high quadrant of that tail, distinct from $x$.
Grow a second open region $W$ from the singleton seed $y$ using the
same two end neighbourhoods. Then $y\in V\cap W$ but $x\notin W$,
since the central seed belongs to neither end neighbourhood in its
own copy.

The set $U\setminus W$ is open. In each complete copy, the
[expansion formula](results/neighbourhoods.md) expresses the preimage
of $U$ as the union of some of three disjoint open pieces: its central
singleton seed if present, and whichever of the two end neighbourhoods
were reached. The preimage of $W$ consists of its own singleton seed
if present and some of those same two available end neighbourhoods.
Removing it from the preimage of $U$ leaves a union of unselected open
pieces with at most one closed singleton removed. Thus $W$ and
$U\setminus W$ separate $V$, a contradiction. $\blacksquare$
