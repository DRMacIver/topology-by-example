---
value: true
status: lean
lean: TopologyByExample.PuncturedKnasterKuratowskiFan.baireSpace
---
Since $K^*$ is homeomorphic to $P$, it suffices to show that $P$ is a Baire space. Let
$$G = \{(c, y) : c \in F,\ 0 < y < \tfrac12,\ y \notin \mathbb{Q}\} \subseteq P.$$
The set $G$ is a $G_\delta$ set of the plane: $F = C \cap \bigcap_{e \in E} (\mathbb{R} \setminus \{e\})$
is the intersection of a closed set (a countable intersection of open sets in a metric space) and
countably many open sets, since [$E$ is countable](../knaster-kuratowski-fan/results/endpoints.md),
and the irrationals are the intersection of the open sets $\mathbb{R} \setminus \{q\}$,
$q \in \mathbb{Q}$. So $G$ is
[completely metrizable](../../theorems/g-delta-completely-metrizable.md) and hence a
[Baire space](../../theorems/completely-metrizable-implies-baire.md). It is dense in $P$: near
$(c, y) \in P$ there are points $(f, y')$ of $G$ with
[$f \in F$ as close to $c$ as we like](../knaster-kuratowski-fan/results/endpoints.md) and $y'$ an
irrational in $(y, \tfrac12)$ close to $y$. So $P$ is a Baire space, since
[a space with a dense Baire subspace is a Baire space](../../theorems/baire-dense-subspace.md).
$\blacksquare$
