---
name: Lindelöf locally metrizable spaces have cardinality at most continuum
kind: implication
hypotheses: [lindelof, locally-metrizable]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.card_le_continuum_of_lindelof_of_locallyMetrizable
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [locally metrizable](../properties/locally-metrizable.md) space has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

If $X$ is empty, $|X| = 0 \le \mathfrak{c}$. Otherwise, every point lies in an open metrizable subspace, and since $X$ is Lindelöf we can cover $X$ by countably many open metrizable subspaces $U_n$ ($n \in \mathbb{N}$), each equipped with a compatible metric $d_n$.

For each subset $S \subseteq \mathbb{N}$ and each function $f : \mathbb{N} \times \mathbb{N} \to \mathbb{N}$, define
$$K(S, f) = \Bigl\{x \in X : (\forall n,\, n \in S \iff x \in U_n) \text{ and } \Bigl(\forall n, m \in S,\, \forall z \in U_n \setminus U_m,\, d_n(x, z) \ge \frac{1}{f(n, m) + 1}\Bigr)\Bigr\}.$$
These sets cover $X$: given $x \in X$, take $S = \{n \in \mathbb{N} : x \in U_n\}$; for any $n, m \in S$, since $U_n \cap U_m$ is open in $U_n$ and contains $x$, there exists $k \in \mathbb{N}$ such that the open $d_n$-ball of radius $\frac{1}{k + 1}$ around $x$ lies in $U_m$, so setting $f(n, m) = k$ (and $0$ otherwise) places $x \in K(S, f)$.

Each $K(S, f)$ is closed in $X$. Indeed, take $y \notin K(S, f)$:
- If $y \in U_n$ for some $n \notin S$, then $U_n$ is an open neighbourhood of $y$ disjoint from $K(S, f)$.
- If $y \notin U_n$ for some $n \in S$, pick any $k$ with $y \in U_k$: if $k \notin S$ then $U_k$ is an open neighbourhood of $y$ disjoint from $K(S, f)$; if $k \in S$ then $y \in U_k \setminus U_n$, so the open $d_k$-ball in $U_k$ of radius $\frac{1}{f(k, n) + 1}$ around $y$ is open in $X$ and disjoint from $K(S, f)$.
- If $y$ agrees with $S$ on all $U_n$ but fails the distance bound for some $n, m \in S$ and $z \in U_n \setminus U_m$, then $d_n(y, z) < \frac{1}{f(n, m) + 1}$. Setting $\varepsilon = \frac{1}{f(n, m) + 1} - d_n(y, z) > 0$, the open $d_n$-ball of radius $\varepsilon$ around $y$ in $U_n$ is open in $X$ and disjoint from $K(S, f)$ by the triangle inequality.

Whenever $K(S, f)$ is nonempty, $S$ is nonempty, so picking $n_0 \in S$ gives $K(S, f) \subseteq U_{n_0}$. As a closed subspace of the Lindelöf space $X$, $K(S, f)$ is Lindelöf; as a subspace of the metrizable space $U_{n_0}$, it is metrizable. Hence $K(S, f)$ is second countable and Hausdorff, and therefore has cardinality at most $\mathfrak{c}$ (each point is uniquely determined by the family of members of a countable basis containing it).

Since there are at most $2^{\aleph_0} \cdot \aleph_0^{\aleph_0} = \mathfrak{c}$ pairs $(S, f)$, the union $X = \bigcup_{S, f} K(S, f)$ has cardinality at most $\mathfrak{c} \cdot \mathfrak{c} = \mathfrak{c}$. $\blacksquare$
