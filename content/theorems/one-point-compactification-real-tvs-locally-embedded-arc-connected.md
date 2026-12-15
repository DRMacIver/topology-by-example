---
name: One-point compactification of a non-locally-compact Hausdorff real TVS is locally connected by embedded arcs
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.real-tvs-topology, ~arg1.t2, arg1.locally-compact, result.locally-embedded-arc-connected]
status: lean
lean: TopologyByExample.SatW1.locallyEmbeddedArcConnected_onePoint_of_realVectorTopologySpace
lean_proof: "fun h1 h2 ↦ by let := h1; let := h2; exact or_iff_not_imp_left.mpr TopologyByExample.SatW1.locallyEmbeddedArcConnected_onePoint_of_realVectorTopologySpace"
---
## Statement

If $X$ is a Hausdorff space [having a real TVS topology](../properties/real-tvs-topology.md) that is not [locally compact](../properties/locally-compact.md), then its [one-point compactification](../operators/one-point-compactification.md) $X^*$ is [locally connected by embedded arcs](../properties/locally-embedded-arc-connected.md).

## Proof

Equip $X$ with a compatible real topological vector space structure. Every neighbourhood $U$ of $0$ in $X$ contains a *balanced* open neighbourhood $B$ of $0$ (meaning $r B \subseteq B$ whenever $|r| \le 1$): continuity of scalar multiplication at $(0, 0)$ gives $\delta > 0$ and an open neighbourhood $W$ of $0$ with $r W \subseteq U$ for all $|r| < \delta$, and $B = \bigcup_{0 < |r| < \delta} r W$ is open, balanced, contains $0$, and lies in $U$.

*Two segments in a Hausdorff subspace.* If a subset $S \subseteq X$ contains the closed line segments $[x_0, a]$ and $[x_0, b]$ for distinct $a, b \in S$, then $a$ and $b$ are joined by an embedded arc in $S$. Because $S$ is Hausdorff, any continuous injective path in $S$ is an embedding. If $a = x_0$, $b = x_0$, or $b - x_0 = c(a - x_0)$ with $c > 0$, the straight segment from $a$ to $b$ lies in $[x_0, a] \cup [x_0, b] \subseteq S$. Otherwise, $[x_0, a]$ and $[x_0, b]$ meet only at $x_0$, and their concatenation from $a$ through $x_0$ to $b$ is a continuous injective path in $S$.

*Neighbourhoods of finite points.* Let $x \in X$ and let $U \subseteq X^*$ be an open neighbourhood of $x$. Choose a balanced open neighbourhood $B$ of $0$ in $X$ with $x + B \subseteq U \cap X$. Then $V = x + B$ is an open neighbourhood of $x$ in $X$ (hence in $X^*$) contained in $U$, and $V$ contains the segment $[x, y]$ for every $y \in V$. By the two-segments lemma, $V$ is connected by embedded arcs.

*Rays avoiding compact sets.* Let $C \subseteq X$ be compact and let $p \in X \setminus C$. We claim there is $v \in X \setminus \{0\}$ such that the ray $R(p, v) = \{p + s v : s \ge 0\}$ is disjoint from $C$. If $C = \emptyset$, any $v \ne 0$ works (since $X$ is not locally compact, it cannot be a subsingleton). Otherwise pick $c_0 \in C$ and suppose for a contradiction that every nonzero $y \in X$ has some $s \ge 0$ with $p + s y \in C$. Let $C' = C - p$, a compact set not containing $0$, and choose a balanced open neighbourhood $B$ of $0$ disjoint from $C'$. For each $y \in B \setminus \{0\}$, there is $s > 0$ with $s y \in C'$; we cannot have $s \le 1$ since $B$ is balanced and misses $C'$, so $s > 1$ and $y = s^{-1}(s y) \in [0, 1] \cdot C'$. Also $0 = 0 \cdot (c_0 - p) \in [0, 1] \cdot C'$, so $B \subseteq [0, 1] \cdot C'$. The set $[0, 1] \cdot C'$ is compact, hence a compact neighbourhood of $0$; by translation every point of $X$ has a compact neighbourhood, and since $X$ is Hausdorff it is locally compact, a contradiction.

*Properties of a nonzero ray.* Fix $p \in X$ and $v \ne 0$.
1. *Leaving compact sets:* For any compact $K \subseteq X$, continuity of scalar multiplication at $(0, x)$ for each $x \in K - p$ and compactness of $K - p$ give $\delta > 0$ such that $r(K - p)$ misses $v$ for all $|r| < \delta$; thus $p + s v \notin K$ for all $s > 1/\delta$.
2. *Closedness:* Choose a balanced open neighbourhood $B$ of $0$ with $v \notin B + B$. For any $x \in \overline{R(p, v)}$, pick $s_1 \ge 0$ with $p + s_1 v \in x + B$. Any $s \ge 0$ with $p + s v \in x + B$ satisfies $|s - s_1| < 1$ (otherwise $(s - s_1)^{-1}((p + s v) - x) - (s - s_1)^{-1}((p + s_1 v) - x) = v \in B + B$), so $(x + B) \cap R(p, v)$ lies in the compact (hence closed) segment $\{p + s v : 0 \le s \le s_1 + 1\}$, giving $x \in R(p, v)$.
3. *Embedded arc to $\infty$:* Define $\gamma : I \to X^*$ by $\gamma(t) = p + \frac{t}{1 - t} v$ for $t < 1$ and $\gamma(1) = \infty$. By (1), $\gamma$ is continuous at $1$, hence continuous and injective. At $t < 1$, for any $\eta > 0$, a balanced open neighbourhood $B$ of $0$ missing $\eta v$ gives an open neighbourhood $\gamma(t) + B$ in $X$ whose preimage along the line lies within $\eta$ of $t/(1 - t)$; at $t = 1$, complements in $X^*$ of initial compact segments of the ray restrict the preimage to arbitrarily small neighbourhoods of $1$. Thus $\gamma$ is an embedding.

*Neighbourhoods of $\infty$.* Let $U$ be an open neighbourhood of $\infty$ in $X^*$, so $C = X \setminus U$ is compact. We show that $U$ itself is connected by embedded arcs. Let $u, w \in U$ be distinct. If one of them is $\infty$ and the other is $p \in X \setminus C$, choose a ray $R(p, v)$ missing $C$; by (3) its closure $R(p, v) \cup \{\infty\}$ gives an embedded arc in $U$ between $p$ and $\infty$. If $u = p$ and $w = q$ are distinct points of $X \setminus C$, choose rays $R(p, v_p)$ and $R(q, v_q)$ missing $C$. If the two rays meet at a point $x_0$, the closed segments $[x_0, p]$ and $[x_0, q]$ lie in $X \setminus C$, so the two-segments lemma yields an embedded arc in $X \setminus C \subseteq U$. If the two rays are disjoint, concatenating the embedded arcs from $p$ to $\infty$ along $R(p, v_p)$ and from $\infty$ to $q$ along $R(q, v_q)$ gives a continuous injective path in $U$; because each ray is closed in $X$ by (2) and each half is an embedding by (3), this concatenation is an embedding. $\blacksquare$
