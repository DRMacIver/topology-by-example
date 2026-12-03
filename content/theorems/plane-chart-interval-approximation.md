---
name: Approximation of interval maps by ambient plane charts
kind: general
status: lean
lean: TopologyByExample.ArcLike.exists_approximating_plane_chart
references:
  - {source: nadler-continuum-theory, locator: "2.35, pp. 32–33"}
---
## Statement

Let $H : \mathbb{R}^2 \to \mathbb{R}^2$ be a homeomorphism, let $f : I \to I$
be continuous, and let $\varepsilon > 0$. There is a homeomorphism
$G : \mathbb{R}^2 \to \mathbb{R}^2$ such that
$$
\|G(t, 0) - H(f(t), 0)\|_\infty < \varepsilon \qquad (t \in I).
$$

## Proof

Extend $f$ to a continuous function $p : \mathbb{R} \to \mathbb{R}$ by setting
$p(t) = f(0)$ for $t < 0$ and $p(t) = f(1)$ for $t > 1$. For each $\alpha > 0$,
define $T_\alpha : \mathbb{R}^2 \to \mathbb{R}^2$ by
$$
T_\alpha(t, s) = \bigl(p(t) + s,\ \alpha(t - p(t) - s)\bigr).
$$
Then $T_\alpha$ is continuous and has continuous inverse
$$
T_\alpha^{-1}(u, v) = \bigl(u + v/\alpha,\ u - p(u + v/\alpha)\bigr),
$$
so $T_\alpha$ is a homeomorphism of $\mathbb{R}^2$. On the segment
$I \times \{0\}$, we have
$$
T_\alpha(t, 0) = \bigl(f(t),\ \alpha(t - f(t))\bigr).
$$

Since $t, f(t) \in I = [0, 1]$, we have $|t - f(t)| \le 1$. Thus for
$0 < \alpha \le 1$, both $T_\alpha(t, 0)$ and $(f(t), 0)$ lie in the compact
rectangle $I \times [-1, 1]$, and
$$
\|T_\alpha(t, 0) - (f(t), 0)\|_\infty = \alpha |t - f(t)| \le \alpha.
$$
Because $H$ is continuous, it is uniformly continuous on the compact rectangle
$I \times [-1, 1]$: there exists $\delta > 0$ such that
$\|H(z) - H(w)\|_\infty < \varepsilon$ whenever $z, w \in I \times [-1, 1]$
satisfy $\|z - w\|_\infty < \delta$. Choosing $\alpha \in (0, \min\{\delta, 1\})$
and setting $G = H \circ T_\alpha$ gives a homeomorphism of $\mathbb{R}^2$ with
$\|G(t, 0) - H(f(t), 0)\|_\infty < \varepsilon$ for every $t \in I$.
$\blacksquare$
