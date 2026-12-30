---
name: Compact subsets of fences with a common point at infinity are finite
kind: general
concerns: {properties: [anticompact]}
status: lean
lean: TopologyByExample.FenceArms.anticompact
---
## Statement

For every index set $I$ and every free ultrafilter on $\mathbb N$, the
[space of fences with a common point at infinity](ultrafilter-fence-arms.md)
is [anticompact](../properties/anticompact.md).

## Proof

We use the notation of the [construction](ultrafilter-fence-arms.md) and
first find an infinite small subset of any infinite $B\subseteq A$.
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
infinitely many arm points forming a small set, which
[some open neighbourhood of $p$ avoids](ultrafilter-fence-arms.md). Removing this neighbourhood
would leave an infinite compact set covered by the finite principal open sets, which have no finite subcover there. $\blacksquare$
