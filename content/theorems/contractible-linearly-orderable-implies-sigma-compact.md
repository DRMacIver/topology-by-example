---
name: Contractible linearly orderable spaces are σ-compact
kind: implication
hypotheses: [contractible, linearly-orderable]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.sigmaCompactSpace_of_contractibleSpace_orderTopology
lean_proof: "by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.sigmaCompactSpace_of_contractibleSpace_orderTopology"
---
## Statement

Every [contractible](../properties/contractible.md) [linearly orderable](../properties/linearly-orderable.md) space is [σ-compact](../properties/sigma-compact.md).

## Proof

Let $X$ carry the order topology of a linear order $<$ and be contractible. It is [path connected](contractible-implies-path-connected.md), hence [connected](path-connected-implies-connected.md) and nonempty. A connected linearly ordered space has the least upper bound property and its closed intervals $[a, b]$ are compact, as in the proof that [connected linearly orderable spaces are locally compact](connected-linearly-orderable-implies-locally-compact.md).

*Claim: there is a sequence $(b_n)$ such that every $x \in X$ satisfies $x \le b_n$ for some $n$.* Suppose not. Then for every sequence $(g_n)$ in $X$ there is $M$ with $g_n < M$ for all $n$; in particular $X$ has no greatest element. Let $H : [0, 1] \times X \to X$ be continuous with $H(0, x) = x$ and $H(1, x) = x_0$ for all $x$. Let $T$ be the set of $t \in [0, 1]$ such that $\{H(t, x) : x \ge x_0\}$ is bounded above. Then $1 \in T$, and $0 \notin T$ since $X$ has no greatest element.

Let $t_0 = \inf T$. We show $t_0 \in T$. Choose $r_n \in T$ with $r_n \to t_0$ and bounds $M_n$ for $\{H(r_n, x) : x \ge x_0\}$, and $M$ with $M_n < M$ for all $n$. For $x \ge x_0$, $H(t_0, x)$ is the limit of $H(r_n, x) \le M$, and $\{z : z \le M\}$ is closed, so $H(t_0, x) \le M$. Hence $t_0 \in T$, so $t_0 > 0$. Fix such an $M$ and choose $M_0 > M$.

Let $s_n = t_0 (1 - 1/(n + 2))$, so that $s_n < t_0$, $s_n \notin T$ and $s_n \to t_0$. Put $y_{-1} = x_0$ and choose recursively $y_n \ge x_0$ with $y_n > y_{n-1}$ and $H(s_n, y_n) > M_0$, as follows. The interval $[x_0, y_{n-1}]$ is compact, so $H(s_n, \cdot)$ is bounded above on it by some $B$. Since $s_n \notin T$, there is $x \ge x_0$ with $H(s_n, x)$ not below $\max(M_0, B)$; as the order is linear, $H(s_n, x) > \max(M_0, B)$, so $x \notin [x_0, y_{n-1}]$, that is, $x > y_{n-1}$. Put $y_n = x$.

The sequence $(y_n)$ is bounded above, so it has a least upper bound $y^*$, and an increasing sequence converges in the order topology to its least upper bound. By continuity $H(s_n, y_n) \to H(t_0, y^*)$, and $\{z : z \ge M_0\}$ is closed, so $H(t_0, y^*) \ge M_0 > M$. But $y^* \ge x_0$, so $H(t_0, y^*) \le M$, a contradiction. This proves the claim.

The reversed order has the same order topology, so the claim applied to it gives a sequence $(a_n)$ such that every $x$ satisfies $x \ge a_m$ for some $m$. Then
$$X = \bigcup_{m, n} [a_m, b_n],$$
a countable union of compact sets. $\blacksquare$
