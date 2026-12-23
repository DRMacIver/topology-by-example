---
property: has-countable-dispersion-set
value: false
status: lean
lean: TopologyByExample.HiddenValues.Swap.not_hasCountableDispersionSet
---
Let $D$ be a countable set of orbits, and let $D'\subseteq X$ be the countable union of these orbits. Let $M$ be the complement of $D$ in the space of orbits. We show that $M$ is connected. Suppose that $O_1$ and $O_2$ are open sets that cover $M$ such that $O_1\cap M$ and $O_2\cap M$ are disjoint and not empty. There are nonempty sets $G_1$ and $G_2$, open in the layered topology, with $G_1^*\subseteq O_1$ and $G_2^*\subseteq O_2$. By the [third property](../index.md) there is a point $z\in G_1\setminus D'$ with $\sigma(z)\in G_2$. Its orbit $q$ belongs to $M$.

Let $K^*$ be a basic neighbourhood of $q$. The set $K\cap G_1$ is not empty, since it contains $z$. By the [third property](../index.md) it contains an orbit that does not belong to $D$. So $K^*$ meets $O_1\cap M$. In the same way it meets $O_2\cap M$. But $q$ belongs to one of the sets $O_1$ and $O_2$, and this set is a neighbourhood of $q$ that does not meet the intersection of the other one with $M$. This is a contradiction.

By the [third property](../index.md) the set $M$ is infinite. So it is not totally disconnected. $\blacksquare$
