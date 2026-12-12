---
value: true
status: lean
lean: instance
---
## Proof

Suppose a compact set $K$ contains a basic open set of cutoff $a$.
The lower rays cover $K$, so a single lower ray covers it by compactness.
Hence $D_K$ is nonempty. It is bounded below by $a$ since the basic set
meets every fibre below $a$.

The corresponding branch $B_K$ is closed, so $K\cap B_K$ is compact.
But this intersection consists exactly of the lower points $l_n$.
The rays $\{x:h(x)<r\}$ for $r<t_K$ cover those points, and no finite
subfamily suffices since $h(l_n)\to t_K$. This is a contradiction.
$\blacksquare$
