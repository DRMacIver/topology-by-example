---
name: Small-fiber maps onto the interval
status: lean
lean: TopologyByExample.PseudoArcConstruction.arc_like_diameter
---
## Statement

For every $\varepsilon > 0$ there is a continuous surjection $f : P \to I$ whose
fibres all have diameter less than $\varepsilon$.

## Proof

Choose a stage $n \ge 1$ whose metric crookedness bound $1/(n + 1)$ is at most
$\varepsilon/2$, and let $h = h_n$ be its Lipschitz plane homeomorphism,
transporting the straight rectangular chain $S_n = (R_0, \dots, R_N)$ to $C_n$.
Writing $\pi_1 : \mathbb{R}^2 \to \mathbb{R}$ for the first coordinate
projection, define $f : P \to I$ by
$$
f(x) = \max\bigl\{0,\ \min\bigl\{1,\ \pi_1(h^{-1}(x))\bigr\}\bigr\}.
$$
Then $f$ is continuous. Because $h$ fixes $(0, 0)$ and $(1, 0)$, we have
$f(0, 0) = 0$ and $f(1, 0) = 1$; since $P$ is [connected](../connected.md), the
image $f(P)$ is a connected subset of $I$ containing $0$ and $1$, so $f$ is
surjective.

Let $x, y \in P$ satisfy $f(x) = f(y)$, and set $(u_1, v_1) = h^{-1}(x)$ and
$(u_2, v_2) = h^{-1}(y)$, both of which lie in $\bigcup S_n$. We show that
$h^{-1}(x)$ and $h^{-1}(y)$ lie in a common straight link $R_i$:

- If $u_1 = u_2$, choose $i$ such that $(u_1, v_1) \in R_i$. Since all links of
  $S_n$ share the same vertical interval $(-\eta, \eta)$ and $v_2 \in (-\eta, \eta)$,
  we also have $(u_2, v_2) \in R_i$.
- If $u_1 \ne u_2$, then clamping forces either $u_1, u_2 \le 0$ or
  $u_1, u_2 \ge 1$. For every $i \ge 1$, the link $R_i$ lies strictly to the
  right of $i/N - 3/(4N) \ge 1/(4N) > 0$, so $u_1, u_2 \le 0$ forces both points
  into $R_0$. Symmetrically, for every $i \le N - 1$, $R_i$ lies strictly to the
  left of $i/N + 3/(4N) \le 1 - 1/(4N) < 1$, so $u_1, u_2 \ge 1$ forces both
  points into $R_N$.

Thus $x$ and $y$ lie in a common link $h(R_i)$ of $C_n$. Taking $i = j$ in the
metric crookedness condition for $C_n$ gives $d(x, y) < 1/(n + 1) \le \varepsilon/2$.
Since this holds for all $x, y$ in the same fibre of $f$, every fibre has
diameter at most $\varepsilon/2 < \varepsilon$. $\blacksquare$
