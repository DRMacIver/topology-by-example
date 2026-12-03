---
name: Approximate factorization through fine interval maps
kind: general
status: lean
lean: TopologyByExample.ArcLike.exists_approximate_interval_factor
references:
  - {source: nadler-continuum-theory, locator: "12.17, pp. 241–243"}
---
## Statement

Let $X$ be a compact metric space, let $g : X \to I$ be continuous, and let $\eta > 0$. Then there exists $\varepsilon > 0$ such that for every continuous surjection $h : X \to I$ whose fibres satisfy $d_X(x, y) < \varepsilon$ whenever $h(x) = h(y)$, there is a continuous map $f : I \to I$ with
$$|g(x) - f(h(x))| < \eta \qquad \text{for all } x \in X.$$

## Proof

Since $X$ is a compact metric space, $g$ is uniformly continuous, so there is $\varepsilon > 0$ such that $d_X(x, y) < \varepsilon$ implies $|g(x) - g(y)| < \eta/2$.

Let $h : X \to I$ be a continuous surjection whose fibres have pairwise distances less than $\varepsilon$. For each $t \in I$, choose $a_t \in h^{-1}(t)$ and set
$$U_t = I \setminus h\bigl(\{x \in X : |g(x) - g(a_t)| \ge \eta/2\}\bigr).$$
The set $\{x \in X : |g(x) - g(a_t)| \ge \eta/2\}$ is closed in the compact space $X$, hence compact, so its continuous image under $h$ is compact and therefore closed in the Hausdorff space $I$. Thus $U_t$ is open in $I$. Moreover, if $h(x) = t = h(a_t)$ then $d_X(x, a_t) < \varepsilon$ and hence $|g(x) - g(a_t)| < \eta/2$, which shows that $t \in U_t$. By definition of $U_t$, whenever $h(x) \in U_t$ we have $|g(x) - g(a_t)| < \eta/2$.

Since $I$ is compact, the open cover $\{U_t : t \in I\}$ has a finite subcover $U_{t_1}, \dots, U_{t_m}$. Because $I$ is compact and metric (hence normal), there is a continuous partition of unity $\rho_1, \dots, \rho_m : I \to [0, 1]$ subordinate to this cover: each $\rho_j$ is continuous with $\rho_j \ge 0$, $\sum_{j=1}^m \rho_j(s) = 1$ for all $s \in I$, and $\rho_j(s) \ne 0$ implies $s \in U_{t_j}$. Define $f : I \to I$ by
$$f(s) = \sum_{j=1}^m \rho_j(s)\, g(a_{t_j}).$$
As a convex combination of values in $I$, the continuous map $f$ takes values in $I$. For every $x \in X$, each summand with $\rho_j(h(x)) \ne 0$ satisfies $h(x) \in U_{t_j}$ and hence $|g(x) - g(a_{t_j})| < \eta/2$, so
$$|g(x) - f(h(x))| = \left|\sum_{j=1}^m \rho_j(h(x))\bigl(g(x) - g(a_{t_j})\bigr)\right| \le \sum_{j=1}^m \rho_j(h(x))\,|g(x) - g(a_{t_j})| \le \sum_{j=1}^m \rho_j(h(x))\,\frac{\eta}{2} = \frac{\eta}{2} < \eta.$$
$\blacksquare$
