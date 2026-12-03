---
value: true
status: lean
lean: TopologyByExample.DeletedRadius.metacompactSpace
---
Take an open cover of $\mathbb{R}^2$ in the deleted radius topology. Since the space is
[hereditarily Lindelöf](hereditarily-lindelof.md) (in particular Lindelöf), the cover has a
countable subcover $\{U_i\}$. Let $E_i$ be the Euclidean interior of $U_i$, and put
$R = \mathbb{R}^2 \setminus \bigcup_i E_i$.

*The remainder $R$ is countable.* For each $z = (z_1, z_2) \in R$, choose $U_i \ni z$ and a basic
neighbourhood $B_{r_z}(z) \subseteq U_i$ with $r_z > 0$. Removing $z$ from $B_{r_z}(z)$ yields
$D_{r_z}(z) \setminus \{(x, z_2) : x \ge z_1\}$, the complement in an open disc of a Euclidean
closed ray, which is Euclidean open and contained in $U_i$. Hence $B_{r_z}(z) \setminus \{z\} \subseteq E_i$,
so $B_{r_z}(z) \setminus \{z\}$ is disjoint from $R$.

For a fixed $\rho > 0$, let $R_\rho = \{z \in R : r_z > \rho\}$. Any two distinct points
$z, w \in R_\rho$ have Euclidean distance at least $\rho$: otherwise $w \in D_{r_z}(z)$ and
$w \notin B_{r_z}(z) \setminus \{z\}$, forcing $w_2 = z_2$ and $w_1 > z_1$, while exchanging the
roles of $z$ and $w$ forces $z_1 > w_1$, a contradiction. Consequently, the open Euclidean discs
$D_{\rho/2}(z)$ for $z \in R_\rho$ are pairwise disjoint. Because the Euclidean plane is second
countable, each $R_\rho$ is countable; taking $\rho = 1/(n + 1)$ over $n \in \mathbb{N}$ shows
that $R = \bigcup_{n \in \mathbb{N}} R_{1/(n + 1)}$ is countable.

*Point-finite refinement.* Because the Euclidean plane is metrizable, each Euclidean open set
$E_i$ is a countable union of Euclidean closed sets. These sets remain closed in the finer deleted
radius topology, lie inside $U_i$, and together cover $\mathbb{R}^2 \setminus R$. The
[countable remainder criterion](../../theorems/countable-closed-refinement-countable-remainder.md)
therefore yields a point-finite open refinement of $\{U_i\}$. $\blacksquare$
