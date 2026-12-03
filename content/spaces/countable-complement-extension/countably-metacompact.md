---
value: false
status: lean
lean: TopologyByExample.CountableComplementExtension.not_countablyMetacompactSpace
---
Enumerate the rational numbers without repetition as $(q_k)_{k \in \mathbb{N}}$, and for each
$n \in \mathbb{N}$ let $F_n = \{q_k : k \ge n\}$. Each $F_n$ is countable and therefore closed in
the countable complement extension, the sequence $(F_n)_{n \in \mathbb{N}}$ is decreasing with
$\bigcap_{n \in \mathbb{N}} F_n = \emptyset$, and each $F_n$ is dense in $\mathbb{R}$ with the
Euclidean topology.

Every open set $G$ in the countable complement extension that contains $F_n$ is dense in the
countable complement extension. Indeed, by the [characterisation of open sets](results/open-sets.md),
write $G = U \setminus C$ with $U$ Euclidean open and $C$ countable. Since $F_n \subseteq U$, the
set $U$ is dense in the Euclidean topology. Given any nonempty open set $V \setminus D$ in the
countable complement extension (with $V$ nonempty Euclidean open and $D$ countable), the
intersection $U \cap V$ is a nonempty Euclidean open subset of $\mathbb{R}$ and is therefore
uncountable; removing the countable set $C \cup D$ leaves a nonempty intersection
$(U \setminus C) \cap (V \setminus D)$.

If the space were countably metacompact, the
[decreasing closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md)
would give open supersets $G_n \supseteq F_n$ with $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$.
Because the space is [Baire](baire.md), however, the intersection of these countably many dense
open sets is dense and in particular nonempty, a contradiction. $\blacksquare$
