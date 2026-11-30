---
value: true
status: lean
lean: TopologyByExample.CountableComplementExtension.baireSpace
---
Let $G_1, G_2, \dots$ be dense open sets; we show that $\bigcap_n G_n$ meets every nonempty open
set $W$. By the description of the [open sets](results/open-sets.md),
$G_n = U_n \setminus C_n$ and $W = V \setminus D$ with $U_n$, $V$ Euclidean open and $C_n$, $D$
countable; $V$ is nonempty, as it contains $W$.

*Each $U_n$ is Euclidean dense.* A nonempty Euclidean open set is open, so it meets the dense set
$G_n$, and $G_n \subseteq U_n$.

The Euclidean line is a Baire space, since it is completely metrizable and
[completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md).
Let $E = D \cup \bigcup_n C_n$, a countable set. For each $e \in E$ the set
$\mathbb{R} \setminus \{e\}$ is Euclidean open and dense. So the sets $U_n$ and
$\mathbb{R} \setminus \{e\}$, $e \in E$, form a countable family of Euclidean dense open sets,
and their intersection $\bigl(\bigcap_n U_n\bigr) \setminus E$ is Euclidean dense. It meets the nonempty
Euclidean open set $V$, at a point $x$. Then $x \in V \setminus D = W$ and
$x \in U_n \setminus C_n = G_n$ for every $n$. $\blacksquare$

Since the space is nonempty, it is of second category, by the theorem that
[a nonempty Baire space is of second category](../../theorems/baire-nonempty-implies-second-category.md).
