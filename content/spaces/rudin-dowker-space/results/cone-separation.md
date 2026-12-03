---
name: Cones avoiding a locally avoidable relation
status: lean
lean: TopologyByExample.RudinDowker.exists_pair_free_cone
references:
- source: rudin-1971-dowker
  locator: §III, Lemmas 5–6, pp. 182–184
---
## Statement

Let $t$ be a function on $\{1, 2, \dots\}$ with $t(n) \le \omega_n$ and $\operatorname{cf}(t(n)) > \aleph_0$ for every $n \ge 1$. Let $P$ be a binary relation on Rudin’s Dowker space $X$ such that every point $x \in X$ has an open neighbourhood $U$ in which no pair $(y, z) \in U \times U$ satisfies $P$.

Then there is a function $a$ on $\{1, 2, \dots\}$ with $a(n) < t(n)$ for every $n \ge 1$ such that no pair of points in the box $(a, t]$ satisfies $P$.

## Proof

*Step 1: pairs with bounded cofinality.* Fix a finite aleph $\kappa = \aleph_{m+1}$ ($m \ge 0$), and call a coordinate $k \ge 1$ *low-cofinality* if $\operatorname{cf}(t(k)) \le \kappa$ and *high-cofinality* otherwise. We first find $f$ with $f(k) < t(k)$ for all $k$ such that no pair $(p, q)$ in $(f, t]$ whose coordinates all have cofinality at most $\kappa$ satisfies $P$.

Suppose no such $f$ exists. For each low-cofinality coordinate $k$, we have $\operatorname{cf}(t(k)) = \aleph_j$ for some $1 \le j \le m + 1$; fix a strictly increasing cofinal sequence $(s_{k, \xi})_{\xi < \omega_j}$ in $t(k)$. Since the product $\omega_1 \times \dots \times \omega_{m+1}$ has cardinality $\aleph_{m+1}$, choose a map $r : \omega_{m+1} \to \omega_1 \times \dots \times \omega_{m+1}$ in which every tuple occurs cofinally often in $\omega_{m+1}$.

We recursively construct pairs $(p_\alpha, q_\alpha)$ in $X$ for $\alpha < \omega_{m+1}$, all of whose coordinates lie at most $t(k)$ and have cofinality at most $\kappa$, satisfying $P(p_\alpha, q_\alpha)$. At stage $\alpha < \omega_{m+1}$, define a lower bound $f_\alpha$ as follows: for a low-cofinality coordinate $k$ with $\operatorname{cf}(t(k)) = \aleph_j$, put $f_\alpha(k) = s_{k, r(\alpha)_j} < t(k)$; for a high-cofinality coordinate $k$, put
$$
f_\alpha(k) = \sup_{\beta < \alpha} \max(p_\beta(k), q_\beta(k)).
$$
At a high-cofinality coordinate $k$, every $p_\beta(k)$ and $q_\beta(k)$ has cofinality at most $\kappa < \operatorname{cf}(t(k))$ and therefore lies strictly below $t(k)$; since $|\alpha| < \aleph_{m+1} < \operatorname{cf}(t(k))$, it follows that $f_\alpha(k) < t(k)$. By assumption there is a pair $(p_\alpha, q_\alpha)$ in $(f_\alpha, t]$ with all coordinate cofinalities at most $\kappa$ satisfying $P(p_\alpha, q_\alpha)$.

Define a point $x$ by setting $x(k) = t(k)$ for low-cofinality coordinates $k$, and $x(k) = \sup_{\alpha < \omega_{m+1}} p_\alpha(k)$ for high-cofinality coordinates $k$. At high-cofinality coordinates, $(p_\alpha(k))_{\alpha < \omega_{m+1}}$ is strictly increasing of length $\omega_{m+1}$, so $\operatorname{cf}(x(k)) = \aleph_{m+1} = \kappa$; at low-cofinality coordinates, $\aleph_0 < \operatorname{cf}(x(k)) \le \kappa$. Hence $x \in X$.

By hypothesis, $x$ has a basic neighbourhood $(a, x]$ in which no pair satisfies $P$. For each high-cofinality coordinate $k$, pick $\beta_k < \omega_{m+1}$ with $a(k) < p_{\beta_k}(k)$, and let $\beta = \sup_k \beta_k < \omega_{m+1}$. For each low-cofinality coordinate $k$ with $\operatorname{cf}(t(k)) = \aleph_j$, pick $\eta_k < \omega_j$ with $a(k) < s_{k, \eta_k}$; since $\omega_j$ is regular and uncountable, the supremum $\xi_j < \omega_j$ of $\eta_k$ over all coordinates with $\operatorname{cf}(t(k)) = \aleph_j$ satisfies $a(k) < s_{k, \xi_j}$ for all such $k$. Choose $\alpha > \beta$ with $r(\alpha) = (\xi_1, \dots, \xi_{m+1})$. Then $p_\alpha, q_\alpha \in (a, x]$ while $P(p_\alpha, q_\alpha)$ holds, a contradiction.

*Step 2: combining all cofinality bounds.* For each $m \ge 0$, Step 1 gives a lower bound $f_m$ with $f_m(k) < t(k)$ for all $k$ avoiding all $P$-pairs of cofinality at most $\aleph_{m+1}$. Put $a(k) = \sup_{m \ge 0} f_m(k)$; since $\operatorname{cf}(t(k)) > \aleph_0$, we still have $a(k) < t(k)$ for every $k \ge 1$. Any two points $p, q \in (a, t]$ have a common finite aleph bound $\aleph_{m+1}$ on all their coordinate cofinalities and lie in $(f_m, t]$, so $P(p, q)$ cannot hold. $\blacksquare$
