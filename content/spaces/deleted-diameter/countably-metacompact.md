---
value: true
status: lean
lean: TopologyByExample.DeletedDiameter.countablyMetacompactSpace
---
Let $\{U_i\}$ be a countable open cover of $\mathbb{R}^2$ in the deleted diameter topology, let
$E_i$ be the Euclidean interior of $U_i$, and put $R = \mathbb{R}^2 \setminus \bigcup_i E_i$. The
set $R$ is closed in the Euclidean topology, hence closed in the finer deleted diameter topology.

The set $R$ is also discrete in the deleted diameter topology. For any $z \in R$, choose a cover
member $U_i$ containing $z$ and a basic neighbourhood $B_r(z) \subseteq U_i$. Removing $z$ from
$B_r(z)$ removes the entire horizontal line through $z$ from the open disc $D_r(z)$, leaving a
Euclidean open set $B_r(z) \setminus \{z\}$ contained in $U_i$, hence in $E_i$, and therefore
disjoint from $R$. Thus $B_r(z) \cap R = \{z\}$.

Because the Euclidean plane is metrizable, each Euclidean open set $E_i$ is a countable union of
Euclidean closed sets. These remain closed in the finer deleted diameter topology, refine the cover
$\{U_i\}$, and leave the closed discrete remainder $R$. The
[closed discrete remainder criterion](../../theorems/countable-closed-refinement-discrete-remainder.md)
therefore gives a point-finite open refinement of $\{U_i\}$. $\blacksquare$
