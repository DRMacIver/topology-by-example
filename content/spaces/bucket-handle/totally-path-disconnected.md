---
value: false
status: lean
lean: TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
---
The map $\gamma : I \to I^{\mathbb{N}}$ given by
$$\gamma(t) = (t / 2^n)_{n \in \mathbb{N}} \qquad (0 \le t \le 1)$$
is continuous. For every $n \in \mathbb{N}$ we have $t / 2^{n+1} \le 1/2$, so $T(t / 2^{n+1}) = 2(t / 2^{n+1}) = t / 2^n$, which shows that $\gamma$ takes values in $B$. Since $\pi_0(\gamma(t)) = t$, $\gamma$ is injective, giving a nonconstant path in $B$ (indeed an arc, as $I$ is compact and $B$ is Hausdorff). $\blacksquare$
