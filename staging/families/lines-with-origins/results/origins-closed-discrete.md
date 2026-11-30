---
name: The origins form a closed set without accumulation points
status: lean
lean: TopologyByExample.LineWithOrigins.isClosed_range_origin_and_not_accPt
order: 6
---
## Statement

The set $O = \{0_i : i \in I\}$ of origins is closed, and no point of the space is an accumulation
point of $O$.

## Proof

*$O$ is closed.* Its preimage under each $\varphi_j$ is $\{0\}$.

*No accumulation point.* For $i \in I$ let $U_i$ be the set of points other than the origins
$0_k$, $k \ne i$; it is open, since $\varphi_k^{-1}(U_i)$ is the real line for $k = i$ and the
real line without $0$ otherwise. The only point of $O$ in $U_i$ is $0_i$. A point $0_i$ has the
neighbourhood $U_i$, which meets $O$ only in $0_i$ itself. A point $x \ne 0$ has the
neighbourhood $U_i \setminus \{0_i\}$ for any $i$, open since points are closed, which misses
$O$. $\blacksquare$
