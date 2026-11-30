---
value: false
status: lean
lean: TopologyByExample.IndiscreteRationalExtension.not_not_isMeagre_univ
---
We show that $X$ is the union of countably many nowhere dense sets: $\mathbb{R} = \mathbb{P} \cup
\bigcup_{q \in \mathbb{Q}} \{q\}$.

*Every nonempty open set of $X$ meets $\mathbb{Q}$.* It contains a neighbourhood of one of its
points $x$, hence a set $\mathbb{Q} \cap U$ with $U$ a Euclidean open set containing $x$, which is
nonempty.

The set $\mathbb{P}$ is closed, since $\mathbb{Q}$ is open, and by the claim its interior is
empty; so it is nowhere dense. Each point $q \in \mathbb{Q}$ is closed, since $X$ is Hausdorff
(its topology is finer than the Euclidean one). It is not open: an open set containing $q$ contains
$\mathbb{Q} \cap U$ for a Euclidean open set $U$ containing $q$, and this set has points other than
$q$. So $\{q\}$ is closed with empty interior, hence nowhere dense. $\blacksquare$
