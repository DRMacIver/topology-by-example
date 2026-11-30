---
name: 'The rationals are closed but not a $G_\delta$ set'
status: lean
lean: TopologyByExample.MichaelLine.isClosed_rationals_and_not_isGδ
order: 2
---
## Statement

The set $\mathbb{Q}$ is closed in the Michael line $M$, and it is not the
intersection of countably many open subsets of $M$.

## Proof

*Closed.* Its complement $\mathbb{P}$ is a set of irrationals, hence open.

*Not a $G_\delta$ set.* Suppose that $\mathbb{Q} = \bigcap_n U_n$ with each
$U_n$ open in $M$. Let $V_n$ be the interior of $U_n$ in the Euclidean topology.
Each rational $q$ lies in $U_n$, which contains an interval around $q$, so
$q \in V_n$. Hence $\mathbb{Q} \subseteq \bigcap_n V_n \subseteq \bigcap_n U_n = \mathbb{Q}$.
Each $V_n$ is Euclidean open and dense in $\mathbb{R}$, since it contains
$\mathbb{Q}$, and each set $\mathbb{R} \setminus \{q\}$, $q \in \mathbb{Q}$, is
Euclidean open and dense. The real line is completely metrizable, so it is a
Baire space (by [completely metrizable spaces are Baire spaces](../../../theorems/completely-metrizable-implies-baire.md)),
and the intersection of the countably many dense open sets $V_n$ and
$\mathbb{R} \setminus \{q\}$ is dense, in particular nonempty. But this
intersection is $\bigcap_n V_n \setminus \mathbb{Q} = \emptyset$, a
contradiction. $\blacksquare$
