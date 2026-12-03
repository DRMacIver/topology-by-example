---
name: The decreasing closed-tail obstruction
status: lean
lean: TopologyByExample.RudinDowker.closed_tail_obstruction
references:
- source: rudin-1971-dowker
  locator: §II, Lemmas 1–3, pp. 179–181
---
## Statement

For each positive integer $n$, let
$$
D_n = \{x \in X : \text{some } k \ge n \text{ satisfies } x(k) = \omega_k\}.
$$
These sets are closed, decrease with $n$, and have empty intersection. If $U_n$ is open and $D_n \subseteq U_n$ for every $n \ge 1$, then $\bigcap_{n \ge 1} U_n \ne \emptyset$.

## Proof

*Closedness, monotonicity, and empty intersection.* If $x \notin D_n$, then $x(k) < \omega_k$ for all $k \ge n$, so the open box $(0, x]$ is disjoint from $D_n$; hence $D_n$ is closed. The inclusion $D_{n+1} \subseteq D_n$ follows directly from the definition. If a point $x \in X$ belonged to every $D_n$, then $x(k) = \omega_k$ would hold for arbitrarily large $k$, giving $\operatorname{cf}(x(k)) = \aleph_k$ for arbitrarily large $k$ and contradicting the finite uniform bound on the cofinalities of $x$. Thus $\bigcap_{n \ge 1} D_n = \emptyset$.

For each $m \ge 1$, let $C_m$ consist of all points $x \in X$ with $x(k) = \omega_k$ for $k \le m$ and $x(k) < \omega_k$ for $k > m$. A *strict tail cone* in $C_m$ above $g \in C_m$ is the set $\{x \in C_m : g(k) < x(k) \text{ for every } k > m\}$.

*Step 1: descending one stratum.* Fix $m \ge 1$, an open set $U \subseteq X$, and $f \in C_{m+1}$ such that $U$ contains the strict tail cone in $C_{m+1}$ above $f$. We show that $U$ contains a strict tail cone in $C_m$. Suppose not; then $S = C_m \setminus U$ meets every strict tail cone in $C_m$.

We recursively construct a chain $(c_\alpha)_{\alpha < \omega_{m+1}}$ in $S$ such that $f(k) < c_\alpha(k)$ for all $k > m + 1$, and $c_\beta(k) < c_\alpha(k)$ for all $\beta < \alpha$ and all $k > m$. At stage $\alpha < \omega_{m+1}$, for each $k > m$ there are fewer than $\aleph_{m+1}$ preceding ordinals $c_\beta(k) < \omega_k$ (and at $k > m + 1$ also $f(k) < \omega_k$). Since $\omega_k$ is regular and $\omega_k \ge \omega_{m+1}$, their supremum $s_k$ lies strictly below $\omega_k$. Setting $g(k) = \omega_k$ for $k \le m$ and $g(k) = s_k + \omega_1$ for $k > m$ gives a point $g \in C_m$ (with cofinality $\aleph_1$ on all tail coordinates), and our assumption yields $c_\alpha \in S$ in the strict tail cone above $g$.

Define $x$ by $x(k) = \omega_k$ for $k \le m$ and $x(k) = \sup_{\alpha < \omega_{m+1}} c_\alpha(k)$ for $k > m$. At coordinate $m + 1$, the strictly increasing chain $(c_\alpha(m + 1))_{\alpha < \omega_{m+1}}$ below $\omega_{m+1}$ is unbounded, so $x(m + 1) = \omega_{m+1}$. For $k > m + 1$, regularity of $\omega_k > \omega_{m+1}$ gives $f(k) < x(k) < \omega_k$. Every coordinate $x(k)$ with $k > m$ has cofinality $\aleph_{m+1}$ (being the supremum of a strictly increasing chain of length $\omega_{m+1}$), while for $k \le m$ we have $\operatorname{cf}(x(k)) = \aleph_k \le \aleph_m$. Hence $x \in C_{m+1}$ lies in the strict tail cone above $f$, so $x \in U$.

On the other hand, let $(a, x]$ be any basic neighbourhood of $x$. For each $k > m$, since $a(k) < x(k)$, pick $\beta_k < \omega_{m+1}$ with $a(k) < c_{\beta_k}(k)$. Because $\omega_{m+1}$ is regular and uncountable, $\beta = \sup_{k > m} \beta_k < \omega_{m+1}$. Then $c_\beta \in (a, x] \cap S$, contradicting $x \in U$ and $S \cap U = \emptyset$.

*Step 2: descending to $C_1$ and intersecting.* For each $n \ge 1$, every point $x \in C_{n+1}$ has $x(n + 1) = \omega_{n+1}$, so $C_{n+1} \subseteq D_n \subseteq U_n$. Applying Step 1 finitely many times yields $g_n \in C_1$ whose strict tail cone in $C_1$ lies in $U_n$. For each $k > 1$, the countably many ordinals $g_n(k) < \omega_k$ have supremum $s_k < \omega_k$ because $\omega_k$ is regular and uncountable. Setting $x(1) = \omega_1$ and $x(k) = s_k + \omega_1$ for $k > 1$ gives a point $x \in C_1$ strictly above every $g_n$ in all coordinates $k > 1$. Hence $x \in \bigcap_{n \ge 1} U_n$. $\blacksquare$
