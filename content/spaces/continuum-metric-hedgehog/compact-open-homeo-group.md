---
value: false
status: lean
lean: TopologyByExample.UniformSpikes.not_compactOpen
lean_proof: >-
  TopologyByExample.UniformSpikes.not_compactOpen (ℝ × Bool) false
---
Choose distinct indices $j_n$ for $n\ge 0$. Let $h_n$ change the
height on arm $j_n$ by
$$
 f_n(t)=\min\bigl(t,\max(t^{n+2},2t-1/2)\bigr)
$$
and fix the other arms. This function is continuous and strictly
increasing, fixes both endpoints and agrees with the identity on
$[1/2,1]$. Hence $h_n$ is a [homeomorphism](finitely-many-orbits.md).

The maps $h_n$ converge to the identity in the compact-open topology.
Take a compact set $K$ in an open set $U$. If $K$ contains the bottom
pole, then $U$ contains all points of sufficiently small height.
Otherwise $K$ misses all points of sufficiently small height since it
is closed. Thus there is a $\delta>0$ such that $h_n$ sends all points
of $K$ below height $\delta$ into $U$ for every $n$, using $f_n(t)\le t$.
The part of $K$ at heights in $[\delta,1/2]$ is compact and misses all
poles, so it meets only [finitely many arms](compact.md).
Consequently $h_n(K)\subseteq U$ for all large $n$.

The points $h_n(a_{j_n}(1/4))$ have heights $(1/4)^{n+2}$ and
converge to the bottom pole. Together with that pole they form a compact
set inside the open set of heights below $1/4$. None of the inverse
maps carries this compact set into that open set, so inversion is
discontinuous at the identity. $\blacksquare$
