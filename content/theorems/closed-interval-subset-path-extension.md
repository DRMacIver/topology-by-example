---
name: Extending maps across interval gaps by small paths
kind: general
status: lean
lean: TopologyByExample.Peano.IntervalClosedSet.exists_continuous_extension
---
## Statement

Let $C \subseteq I$ be closed with $0, 1 \in C$. If $X$ is a nonempty compact [path-connected](../properties/path-connected.md) [locally path-connected](../properties/locally-path-connected.md) metric space, then every continuous map $f : C \to X$ extends to a continuous map $g : I \to X$.

## Proof

Choose a family of [uniformly small joining paths](compact-locally-path-connected-small-paths.md) $p_{x, y} : I \to X$ ($x, y \in X$) from $x$ to $y$: for every $\varepsilon > 0$ there is $\delta > 0$ such that $d(x, y) < \delta$ implies $d(p_{x, y}(u), x) < \varepsilon$ for all $u \in I$. Because $I \setminus C$ is an open subset of $(0, 1)$, its connected components are pairwise disjoint open intervals $(a, b)$ whose endpoints $a, b$ belong to $C$. Define $g : I \to X$ by setting $g = f$ on $C$ and
$$g(t) = p_{f(a), f(b)}\!\left(\frac{t - a}{b - a}\right) \qquad \text{for } a < t < b$$
on each complementary interval $(a, b)$. On each interval $[a, b]$, $g$ is continuous and agrees with $f$ at both endpoints $a$ and $b$.

It remains to verify continuity of $g$ at an arbitrary point $c \in C$. Fix $\varepsilon > 0$. The small-path condition gives $\delta > 0$ such that $d(x, y) < \delta$ implies $d(p_{x, y}(u), x) < \varepsilon/2$ for all $u \in I$. Since $C$ is compact, $f$ is uniformly continuous, so there is $\eta > 0$ such that $u, v \in C$ with $|u - v| < 2\eta$ satisfies $d(f(u), f(v)) < \min(\delta, \varepsilon/2)$. If $t \in I$ lies in a complementary interval $(a, b)$ with $|t - c| < \eta$ and $b - a < \eta$, then $|a - c| \le |a - t| + |t - c| < 2\eta$ and $|b - a| < \eta < 2\eta$; hence $d(f(a), f(b)) < \delta$ and $d(f(a), f(c)) < \varepsilon/2$, giving
$$d\bigl(g(t), f(c)\bigr) \le d\bigl(g(t), f(a)\bigr) + d\bigl(f(a), f(c)\bigr) < \frac{\varepsilon}{2} + \frac{\varepsilon}{2} = \varepsilon.$$
For $t \in C$ with $|t - c| < \eta$, we directly have $d(g(t), f(c)) = d(f(t), f(c)) < \varepsilon/2 < \varepsilon$.

We check the left and right sides of $c$ separately. On the left, if there exists $a_0 \in C$ with $c - \eta < a_0 < c$, then every $t \in (a_0, c)$ either belongs to $C$ or lies in a complementary interval $(a, b) \subseteq (a_0, c)$ of length less than $c - a_0 < \eta$, so $d(g(t), f(c)) < \varepsilon$ for all $t \in (a_0, c)$. If no such $a_0$ exists, then all points of $I$ in $(c - \eta, c)$ (if any, i.e. when $c > 0$) lie in a single complementary interval $(a, c)$ ending at $c$, and continuity of the chosen path $p_{f(a), f(c)}$ at its endpoint $1$ gives $\eta_1 > 0$ such that $d(g(t), f(c)) < \varepsilon$ for all $t \in (c - \eta_1, c) \cap I$.

On the right, symmetrically, if there exists $b_0 \in C$ with $c < b_0 < c + \eta$, then $d(g(t), f(c)) < \varepsilon$ for all $t \in (c, b_0)$; otherwise all points of $I$ in $(c, c + \eta)$ (when $c < 1$) lie in a single complementary interval $(c, b)$ starting at $c$, and continuity of $p_{f(c), f(b)}$ at $0$ gives $\eta_2 > 0$ with $d(g(t), f(c)) < \varepsilon$ on $(c, c + \eta_2) \cap I$. Combining the two one-sided neighbourhoods establishes continuity of $g$ at $c$. $\blacksquare$
