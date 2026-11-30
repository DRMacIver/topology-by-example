---
value: true
status: lean
lean: TopologyByExample.PointedIrrationalExtension.baireSpace
---
The set $\mathbb{P}$ is open in $X$. It is dense: a nonempty open set contains a neighbourhood
of one of its points $x$, hence a set $\mathbb{P} \cap U$ with $U$ a Euclidean open set containing
$x$, which is nonempty.

The subspace topology of $\mathbb{P}$ in $X$ is its Euclidean subspace topology. A generating set $\{x\} \cup (\mathbb{P} \cap U)$ meets $\mathbb{P}$ in
$\mathbb{P} \cap U$, since $x \in U$, so every open set of $X$ meets $\mathbb{P}$ in a Euclidean
open subset of $\mathbb{P}$; conversely $\mathbb{P} \cap U$ is open in $X$ for every Euclidean open
set $U$.

The space of irrationals is a $G_\delta$ subset of the Euclidean line,
$\mathbb{P} = \bigcap_{q \in \mathbb{Q}} (\mathbb{R} \setminus \{q\})$, so it is completely
metrizable, by the theorem that
[a $G_\delta$ subset of a completely metrizable space is completely metrizable](../../theorems/g-delta-completely-metrizable.md),
and hence a Baire space, since
[completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md).
So $X$ is a Baire space, by the theorem that
[a space with a dense open Baire subspace is a Baire space](../../theorems/baire-dense-open-subspace.md).
$\blacksquare$

Since $X$ is nonempty, it is of second category, by the theorem that
[a nonempty Baire space is of second category](../../theorems/baire-nonempty-implies-second-category.md).
