---
value: false
status: lean
lean: TopologyByExample.DuncanSpace.not_not_isMeagre_univ
---
For each integer $N \ge 1$, set
$$F_N = \left\{x \in X : \left|\frac{N(m, x)}{m} - \delta(x)\right| \le \frac{1}{4}
\text{ for every } m \ge N\right\}.$$
Because $N(m, x)/m \to \delta(x)$ as $m \to \infty$ for every $x \in X$, the sets $F_N$
($N \ge 1$) cover $X$. Each $F_N$ is closed: for fixed $m$, every sequence $x \in X$ satisfies
$x_i \ge i + 1$, so $N(m, x)$ depends only on the finitely many coordinates
$x_0, \dots, x_{m-1}$ and is therefore continuous on $X$, as is $\delta$.

We show that every $F_N$ has empty interior, hence is nowhere dense. Fix $x \in X$ and
$n \in \mathbb{N}$; we construct $y \in X \setminus F_N$ agreeing with $x$ on the first $n$
terms ($y_i = x_i$ for $i < n$) and having $\delta(y) = \delta(x)$. Set $a = x_{n-1} + 1$
if $n > 0$ and $a = 1$ if $n = 0$.

- *Case $\delta(x) > 1/2$.* Choose an integer $m \ge \max(N, 4n + 1, a)$. Form $y$ by keeping
  $x_0, \dots, x_{n-1}$, omitting all terms of $x$ strictly below $m$ beyond those, and then
  continuing with all terms of $x$ that are at least $m$. Then $y$ agrees with $x$ on all
  integers at least $m$, so $\delta(y) = \delta(x) > 1/2$ because
  [finite changes preserve density](results/finite-changes.md), whereas $N(m, y) = n < m/4$.
  Hence $|N(m, y)/m - \delta(y)| > 1/2 - 1/4 = 1/4$, so $y \notin F_N$.
- *Case $\delta(x) \le 1/2$.* Choose an integer $m \ge \max(N, 4a + 1)$. Form $y$ by keeping
  $x_0, \dots, x_{n-1}$, inserting every integer from $a$ to $m - 1$, and then continuing with
  all terms of $x$ that are at least $m$. Again $y$ agrees with $x$ on all integers at least
  $m$, so $\delta(y) = \delta(x) \le 1/2$, whereas $N(m, y) = n + (m - a) \ge m - a > 3m/4$.
  Hence $|N(m, y)/m - \delta(y)| > 3/4 - 1/2 = 1/4$, so $y \notin F_N$.

In either case $d(x, y) \le 1/(n + 1)$. Letting $n \to \infty$ produces points of
$X \setminus F_N$ converging to $x$, so $F_N$ has empty interior. Thus $X = \bigcup_{N \ge 1} F_N$
is meagre in itself, and therefore not of second category. $\blacksquare$
