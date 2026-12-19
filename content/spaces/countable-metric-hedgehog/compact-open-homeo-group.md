---
value: false
status: lean
lean: TopologyByExample.Spaces.CountableMetricHedgehog.not_compactOpen
---
Number the spines from zero. Let $f_n$ act on spine $n$ by
[raising the height to the power](finitely-many-orbits.md) $n+2$,
fixing all the other spines.

The maps $f_n$ converge to the identity in the compact-open topology.
Take a compact set $K$ inside an open set $U$. If $K$ misses the
origin, then it [meets only finitely many spines](homogeneous.md) and
is eventually fixed pointwise. Otherwise take a ball $B$ about the
origin inside $U$. Each $f_n$ carries $B$ into itself, and the compact
set $K\setminus B$ is eventually fixed pointwise.

Let $L$ consist of the origin and the points at heights $2^{-(n+2)}$
on their respective spines $n$. This convergent sequence with its
limit is compact and lies in the open ball of radius $1/2$ about the
origin. Yet $f_n^{-1}[L]$ contains the midpoint of spine $n$ for every
$n$. The inverses therefore fail to converge to the identity.
$\blacksquare$
