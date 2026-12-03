---
name: Cardinality $\aleph_\omega^{\aleph_0}$
status: lean
lean: TopologyByExample.RudinDowker.cardinality
---
## Statement

Rudin’s Dowker space $X$ has cardinality $\aleph_\omega^{\aleph_0}$.

## Proof

Let $P = \prod_{m \ge 1} [0, \omega_m]$ be the ambient product of closed ordinal intervals. Since $X \subseteq P$ and each factor $[0, \omega_m]$ has cardinality $\aleph_m \le \aleph_\omega$, we obtain the upper bound
$$
|X| \le |P| \le \aleph_\omega^{\aleph_0}.
$$

For the reverse inequality, projection onto the $m$-th factor shows $|P| \ge \aleph_m$ for every $m \ge 1$, so $|P| \ge \aleph_\omega$ and hence $|P|^{\aleph_0} \ge \aleph_\omega^{\aleph_0}$. We construct an injection from $P^{\mathbb{N}}$ into $X$.

Choose an injection $\varphi : \mathbb{N} \times \{1, 2, \dots\} \to \{2, 3, \dots\}$ satisfying $\varphi(k, m) > m$ for all $k \in \mathbb{N}$ and $m \ge 1$ (for instance, $\varphi(k, m) = 2^k (2m + 1)$). Given a sequence $(p_k)_{k \in \mathbb{N}} \in P^{\mathbb{N}}$, define a point $x \in X$ by setting $x(\varphi(k, m)) = \omega_1 (p_k(m) + 1)$ for all $k \in \mathbb{N}$ and $m \ge 1$, and $x(n) = \omega_1$ at all remaining coordinates $n \ge 1$ (including $n = 1$). Since $p_k(m) \le \omega_m$ with $m \ge 1$, we have $|\omega_1 (p_k(m) + 1)| \le \aleph_1 \cdot \aleph_m = \aleph_m < \aleph_{m+1}$, so $x(\varphi(k, m)) < \omega_{m+1} \le \omega_{\varphi(k, m)}$. Every coordinate of $x$ has cofinality $\aleph_1$, so $x \in X$. Because $a \mapsto \omega_1 (a + 1)$ is injective on ordinals and $\varphi$ is injective, the assignment $(p_k)_{k \in \mathbb{N}} \mapsto x$ is injective. Thus
$$
\aleph_\omega^{\aleph_0} \le |P|^{\aleph_0} \le |X|,
$$
and therefore $|X| = \aleph_\omega^{\aleph_0}$. $\blacksquare$
