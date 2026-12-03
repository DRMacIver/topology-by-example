---
value: true
status: lean
lean: TopologyByExample.GenericLuzinSpace.zeroDimensionalSpace
lean_proof: TopologyByExample.GenericLuzinSpace.zeroDimensionalSpace required_pos_ch
---
The complement $\mathbb{R} \setminus H$ is dense in $\mathbb{R}$: otherwise $H$ would contain a nonempty open interval and hence a nondegenerate compact interval, contradicting that [every compact subset of $H$ is countable](results/compact-subsets.md). For any $u, v \in \mathbb{R} \setminus H$ with $u < v$, we have $H \cap (u, v) = H \cap [u, v]$, so $H \cap (u, v)$ is both open and closed in $H$. Because $\mathbb{R} \setminus H$ is dense in $\mathbb{R}$, these clopen sets form a base for $H$, so $H$ is zero-dimensional. $\blacksquare$
