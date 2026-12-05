---
name: Uniform-height cones and sequential compactness
kind: transfer
operator: uniform-cone
rule: iff-all
property: sequentially-compact
status: lean
lean: TopologyByExample.UniformCone.seqCompactSpace_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [sequentially compact](../properties/sequentially-compact.md) if and only if $X$ is sequentially compact.

## Proof

*If $X$ is sequentially compact.* Let $(z_n)$ be a sequence in $C_u(X)$. Because $[0, 1]$ is compact and metrizable, the sequence of heights $(h(z_n))$ has a subsequence $(h(z_{n_k}))$ converging to some $t \in [0, 1]$.

*Case $t = 0$.* Every neighbourhood of the apex $v$ contains $\{z \in C_u(X) : h(z) < \varepsilon\}$ for some $\varepsilon > 0$. Since $h(z_{n_k}) \to 0$, we have $h(z_{n_k}) < \varepsilon$ for all sufficiently large $k$, so $z_{n_k} \to v$.

*Case $t > 0$.* There is $N$ such that $h(z_{n_k}) > 0$ for all $k \ge N$, so $z_{n_k} = (x_k, s_k) \in X \times (0, 1]$ for all $k \ge N$, with $s_k \to t$ in $(0, 1]$. Because $X$ is sequentially compact, the sequence $(x_{k + N})_{k \in \mathbb{N}}$ has a subsequence converging to some $x_0 \in X$. Along the same indices, $(x_{k + N}, s_{k + N})$ converges to $(x_0, t)$ in $X \times (0, 1]$ and hence in $C_u(X)$.

*If $C_u(X)$ is sequentially compact.* The copy $X \times \{1\}$ at height $1$ is a closed subspace of $C_u(X)$ homeomorphic to $X$. Any sequence in $X \times \{1\}$ has a subsequence converging to a point of $C_u(X)$, which must lie in the closed set $X \times \{1\}$, so $X$ is sequentially compact. $\blacksquare$
