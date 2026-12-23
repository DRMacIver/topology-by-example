---
property: locally-connected
value: true
status: lean
lean: instance
---
We show that $G^*$ is connected for every set $G$ that is open in the layered topology. Suppose that $G^*$ is covered by two disjoint open subsets $O_1$ and $O_2$ of $G^*$ that are not empty. There are nonempty sets $G_1,G_2\subseteq G$, open in the layered topology, with $G_1^*\subseteq O_1$ and $G_2^*\subseteq O_2$. By the [third property](../index.md) there is a point $z\in G_1$ with $\sigma(z)\in G_2$. Its orbit is contained in $G$ and lies in the [closures of $G_1^*$ and of $G_2^*$](strongly-connected.md). So it can belong neither to $O_2$ nor to $O_1$, a contradiction. $\blacksquare$
