---
name: Compact subsets of fences with a common point at infinity
kind: general
concerns: {properties: [anticompact]}
status: lean
lean: TopologyByExample.FenceArms.anticompact
---
## Statement

The [space of fences with a common point at infinity](ultrafilter-fence-arms.md)
is [anticompact](../properties/anticompact.md).

## Proof

We first find an infinite small subset of any infinite $B\subseteq A$.
If $B$ meets infinitely many arms, pick one point $(i_n,k_n)$
from each of countably many distinct arms. In arm $i_n$ let $C$
contain precisely the points above $k_n+n$, and include all unused
arms in $C$. This is large and $N_r C$ misses the chosen points
for $n\ge r$.

Otherwise some arm meets $B$ infinitely. In it choose a sequence
of points of $B$ so far apart that the intervals of radius $n$
about point $n$ are pairwise disjoint. Group the intervals by
the parity of $n$. At least one union is outside $\mathcal U$.
Take the centres in that group, and let $C$ omit the union on
this arm and include everything else. Again $C$ is large and
each fixed thickening meets only finitely many chosen centres.

If a compact set were infinite, it would therefore contain
infinitely many arm points that can be simultaneously avoided
by an open neighbourhood of $p$. Removing this neighbourhood
would leave an infinite compact set covered by the finite principal
upper sets, which have no finite subcover there. $\blacksquare$
