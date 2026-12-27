---
name: 'Recovering an index after a change of scale'
order: 41
status: lean
lean: TopologyByExample.RankedTrace.recognize_near
---
## Statement

Fix an analytic diffeomorphism $g$, a branch $a$ and $n\in\mathbb N$.
For all sufficiently close $u\ne a$ the following holds.
If $|e(v)-e(b)|$ and $|g(e(u))-g(e(a))|$ are each at most $n+1$
times the other, the first differing indicators of $u,a$ and $v,b$
have the same index.

## Proof

The derivatives of $g$ and its inverse at the respective centres give
a fixed two-sided bound comparing $|g(e(u))-g(e(a))|$ and
$|e(u)-e(a)|$. Let $j$ be the first index for $u,a$.
By the [spacing estimate](code.md), this index tends to infinity.
Distances from an earlier index are at least $q_{j-1}/2$ and those
from a later one at most $2q_{j+1}$. Both $q_{j-1}/q_j$ and
$q_j/q_{j+1}$ tend to infinity. Thus neither case allows the fixed
comparison factor. $\blacksquare$
