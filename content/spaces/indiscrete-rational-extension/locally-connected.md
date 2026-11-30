---
value: false
status: lean
lean: TopologyByExample.IndiscreteRationalExtension.not_locallyConnectedSpace
---
Let $d = 0$, a point of $\mathbb{Q}$. We show that the open neighbourhood $\mathbb{Q}$ of $d$ contains no
connected open set containing $d$, so $d$ has no neighbourhood base of connected open sets.

Let $V \subseteq \mathbb{Q}$ be open and connected, with $d \in V$. The identity map from $X$ to the
Euclidean line is continuous, so $V$ is connected in the Euclidean line, hence an interval. An
interval with two points contains a point of the dense set $\mathbb{P}$, which is impossible since
$V \subseteq \mathbb{Q}$. So $V = \{d\}$. But $\{d\}$ is not open: it would contain $\mathbb{Q} \cap U$ for a
Euclidean open set $U$ containing $d$, and $\mathbb{Q} \cap U$ contains points other than $d$, since
$\mathbb{Q}$ is dense and $U \setminus \{d\}$ is a nonempty Euclidean open set. This contradiction shows
that no such $V$ exists. $\blacksquare$
