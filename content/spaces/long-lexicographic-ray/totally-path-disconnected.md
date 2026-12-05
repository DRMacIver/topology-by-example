---
value: true
status: lean
lean: TopologyByExample.LongLexicographicRayProfile.totallyPathDisconnectedSpace
---
## Proof

For each $\alpha < \omega_1$, define $c_\alpha : L \to K$ by
$$
c_\alpha(\beta, x) = \begin{cases} m & \text{if } \beta < \alpha, \\ x & \text{if } \beta = \alpha, \\ M & \text{if } \beta > \alpha. \end{cases}
$$
Then $c_\alpha$ is order-preserving and surjective onto $K$ (since $c_\alpha(\alpha + 1, m) = M$ and $c_\alpha(\alpha, x) = x$ for $x \in B$). A monotone surjection between linearly ordered spaces with the order topology is continuous, because preimages of open rays are open rays.

Let $\gamma : I \to L$ be a continuous path from $p$ to $q$. If $p \ne q$, then exchanging the roles of $p$ and $q$ if necessary we may assume $p < q$, with $p = (\alpha, x)$. Then $c_\alpha(p) = x < c_\alpha(q)$ (either $c_\alpha(q) = y > x$ when $q = (\alpha, y)$, or $c_\alpha(q) = M > x$ when $q$ lies in a later block). Thus $c_\alpha \circ \gamma$ is a nonconstant path in $K$, contradicting that [the lexicographically ordered Hilbert cube is totally path disconnected](../lexicographic-hilbert-cube/totally-path-disconnected.md). Hence $p = q$, so every path in $L$ is constant. $\blacksquare$
