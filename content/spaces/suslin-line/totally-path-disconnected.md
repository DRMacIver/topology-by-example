---
value: true
status: lean
lean: instance
---
## Proof

Let $\gamma : I \to S$ be a continuous path. Its image $\gamma(I)$ is connected and separable (the image $\gamma(I \cap \mathbb{Q})$ is a countable dense subset of $\gamma(I)$).

Suppose for contradiction that $\gamma(I)$ contains two distinct points $x < y$. Because $\gamma(I)$ is connected in the order topology, it is order-convex, so $(x, y) \subseteq \gamma(I)$. Since $(x, y)$ is open in $\gamma(I)$ and every open subspace of a separable space is separable, $(x, y)$ would be separable, contradicting that every nonempty open subinterval of $S$ is nonseparable. Hence $\gamma$ is constant. $\blacksquare$
