---
value: true
status: lean
lean: TopologyByExample.KTopology.baireSpace
---
Let $\iota$ be the identity map from $\mathbb{R}$ with the K-topology to
$\mathbb{R}$ with the Euclidean topology. It is continuous, since every Euclidean
open set $U$ is open in the K-topology, as $U = U \setminus \emptyset$, and it is
surjective.

*Every nonempty open set $W$ of the K-topology contains a nonempty Euclidean open
set.* Write $W = U \setminus B$ with $U$ Euclidean open and $B \subseteq K$; then
$U$ is nonempty. The set $K \cup \{0\}$ is closed in the Euclidean topology, since
it consists of the terms of the sequence $(1/n)$ and its limit $0$, so
$V = U \setminus (K \cup \{0\})$ is Euclidean open. It is nonempty, since $U$ is
a nonempty Euclidean open set, hence uncountable, and $K \cup \{0\}$ is countable.
And $V \subseteq U \setminus B = W$, since $B \subseteq K$. The preimage of $V$
under $\iota$ is $V$.

The Euclidean line is a Baire space, since it is completely metrizable (its usual
metric is complete) and
[completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md).
So the K-topology is a Baire space, by the theorem that
[a space mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets is Baire](../../theorems/baire-continuous-surjection.md).
$\blacksquare$

Since the space is nonempty, it is of second category, by the theorem that
[a nonempty Baire space is of second category](../../theorems/baire-nonempty-implies-second-category.md).
