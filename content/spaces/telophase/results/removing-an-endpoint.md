---
name: Removing an endpoint leaves the unit interval
order: 1
status: lean
lean: TopologyByExample.Telophase.nonempty_homeomorph_compl_endpoint
---
## Statement

The subspaces $X \setminus \{1^*\}$ and $X \setminus \{1\}$ are each homeomorphic to $I$.

## Proof

The map $\varphi_0$ is a bijection from $I$ onto $X \setminus \{1^*\}$. It is continuous, being the
composite of the inclusion of $I \times \{0\}$ in the disjoint sum and the quotient map. It maps
open sets to open sets: for $V$ open in $I$, $\varphi_0^{-1}(\varphi_0(V)) = V$ and
$\varphi_1^{-1}(\varphi_0(V)) = V \setminus \{1\}$, both open since points of $I$ are closed. So
$\varphi_0$ is a homeomorphism of $I$ onto the open set $X \setminus \{1^*\}$. Exchanging the roles
of $\varphi_0$ and $\varphi_1$ gives the same for $X \setminus \{1\}$. $\blacksquare$
