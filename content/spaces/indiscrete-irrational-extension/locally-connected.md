---
value: false
status: lean
lean: TopologyByExample.IndiscreteIrrationalExtension.not_locallyConnectedSpace
---
Let $d = \sqrt{2}$, a point of $\mathbb{P}$. We show that the open neighbourhood $\mathbb{P}$ of $d$ contains no
connected open set containing $d$, so $d$ has no neighbourhood base of connected open sets.

Let $V \subseteq \mathbb{P}$ be open and connected, with $d \in V$. The identity map from $X$ to the
Euclidean line is continuous, so $V$ is connected in the Euclidean line, hence an interval. An
interval with two points contains a point of the dense set $\mathbb{Q}$, which is impossible since
$V \subseteq \mathbb{P}$. So $V = \{d\}$. But $\{d\}$ is not open: it would contain $\mathbb{P} \cap U$ for a
Euclidean open set $U$ containing $d$, and $\mathbb{P} \cap U$ contains points other than $d$, since
$\mathbb{P}$ is dense and $U \setminus \{d\}$ is a nonempty Euclidean open set. This contradiction shows
that no such $V$ exists. $\blacksquare$
