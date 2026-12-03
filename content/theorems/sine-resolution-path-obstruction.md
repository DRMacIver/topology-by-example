---
name: Paths cannot leave an inserted sine interval
kind: general
status: lean
lean: TopologyByExample.SineInsertion.projection_eq_of_joined
references:
  - {source: nadler-continuum-theory, locator: "2.27, pp. 28–30 (sine-insertion method)"}
---
## Statement

In the [radial sine resolution](sine-resolution-atomicity.md) $R_p(X)$ of a metric space $X$ at $p \in X$, every path starting in the inserted fibre $\pi^{-1}(\{p\})$ remains in $\pi^{-1}(\{p\})$.

## Proof

Let $\gamma : I \to R_p(X)$ be a continuous map with $\pi(\gamma(0)) = p$.
Composing $\gamma$ with $(x, t) \mapsto (d(x, p), t)$ produces a continuous path $(u, v) : I \to [0, \infty) \times [-1, 1]$ such that $u(0) = 0$ and $v(s) = \sin(1 / u(s))$ whenever $u(s) > 0$.

Let $Z = \{s \in I : u(s) = 0\}$. Since $u$ is continuous, $Z$ is closed in $I$.
We show that $Z$ is also open in $I$. Fix $s_0 \in Z$. By continuity of $v$ at $s_0$, there is $\delta > 0$ such that $|v(s) - v(s_0)| < 1$ for every $s \in I$ with $|s - s_0| < \delta$.

Suppose for contradiction that some $s_1 \in I$ with $|s_1 - s_0| < \delta$ satisfies $u(s_1) > 0$.
By the intermediate value theorem, as $s$ varies over the closed interval between $s_0$ and $s_1$, the value $u(s)$ takes every number in $(0, u(s_1)]$.
Choosing $r_1, r_2 \in (0, u(s_1)]$ with $\sin(1/r_1) = 1$ and $\sin(1/r_2) = -1$ gives times $t_1, t_2$ between $s_0$ and $s_1$ with $v(t_1) = 1$ and $v(t_2) = -1$.
Both $t_1$ and $t_2$ lie within $\delta$ of $s_0$, so
$$2 = |v(t_1) - v(t_2)| \le |v(t_1) - v(s_0)| + |v(s_0) - v(t_2)| < 1 + 1 = 2,$$
a contradiction.
Hence $u(s) = 0$ for all $s \in I$ with $|s - s_0| < \delta$, proving that $Z$ is open in $I$.

Since $I$ is connected and $0 \in Z$, we conclude that $Z = I$. Thus $d(\pi(\gamma(s)), p) = 0$, and hence $\pi(\gamma(s)) = p$, for all $s \in I$. $\blacksquare$
