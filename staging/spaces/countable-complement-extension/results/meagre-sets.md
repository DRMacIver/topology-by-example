---
name: The meagre sets are the Euclidean meagre sets
status: lean
lean: TopologyByExample.CountableComplementExtension.isMeagre_iff
order: 2
---
## Statement

A set $S \subseteq \mathbb{R}$ is meagre in the countable complement extension topology if and
only if it is meagre in the Euclidean topology.

## Proof

Write "open", "closed" and "nowhere dense" for the countable complement extension topology, and
qualify the Euclidean notions. By the description of the
[open sets](open-sets.md), the open sets are the sets $U \setminus C$ with $U$ Euclidean open and
$C$ countable, and every Euclidean open set is open. We use two facts about the Euclidean line:
a countable set is Euclidean meagre (each point is Euclidean closed with empty interior), and a
nonempty Euclidean open set is uncountable, so a Euclidean open set contained in a countable set
is empty.

*A nowhere dense set $N$ is Euclidean meagre.* The complement of $\overline{N}$ is open, so it
equals $U \setminus C$ with $U$ Euclidean open and $C$ countable. A point outside $U$ is not in
$U \setminus C$, so $\mathbb{R} \setminus U \subseteq \overline{N}$. The Euclidean interior $W$
of the Euclidean closed set $\mathbb{R} \setminus U$ is open and contained in $\overline{N}$, so
$W$ lies in the interior of $\overline{N}$, which is empty. Hence $\mathbb{R} \setminus U$ is
Euclidean nowhere dense. A point of $N$ is not in $U \setminus C$, so
$N \subseteq (\mathbb{R} \setminus U) \cup C$, a union of a Euclidean nowhere dense set and a
countable set, which is Euclidean meagre.

*A Euclidean nowhere dense set $N$ is nowhere dense.* Let $K$ be its Euclidean closure; it is
closed, since the topology is finer than the Euclidean one. Let $U \setminus C$ be the interior
of $K$, with $U$ Euclidean open and $C$ countable. Then $U \setminus K \subseteq C$, and
$U \setminus K$ is Euclidean open, so it is empty and $U \subseteq K$. So $U$ lies in the Euclidean
interior of $K$, which is empty, and the interior $U \setminus C$ of $K$ is empty. As
$N \subseteq K$, the set $N$ is nowhere dense.

*Conclusion.* A meagre set is contained in a countable union of nowhere dense sets, each of them
Euclidean meagre by the first part, so it is Euclidean meagre. A Euclidean meagre set is contained
in a countable union of Euclidean nowhere dense sets, each of them nowhere dense by the second
part, so it is meagre. $\blacksquare$
