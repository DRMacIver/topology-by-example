---
name: The Fréchet weighted metric induces the countable product topology
kind: general
status: lean
lean: TopologyByExample.FrechetProductMetric.metric_spec
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 7, p. 152'}
---
## Statement

Let $(X, d)$ be a metric space with a uniform finite bound on its distances.
On $X^{\mathbb{N}}$, the formula
$$
D(x, y) = \sum_{n=0}^{\infty} 2^{-(n+1)} d(x_n, y_n)
$$
defines a metric inducing the product topology. Consequently, the identity
map is a homeomorphism between this metric space and the topological product.

## Proof

Choose a nonnegative bound $B$ for the distances of $d$. Each summand is
nonnegative and at most $B 2^{-(n+1)}$, so the series converges uniformly by
the Weierstrass $M$-test. Symmetry follows term by term, and summing the
coordinate triangle inequalities gives the triangle inequality for $D$. If
$D(x, y) = 0$, every summand vanishes; since all weights $2^{-(n+1)}$ are
positive, $x_n = y_n$ for every $n \in \mathbb{N}$, so $x = y$.

For fixed $x \in X^{\mathbb{N}}$, each summand is a continuous function of $y$
in the product topology. Uniform convergence makes $D(x, \cdot)$ continuous in
the product topology, so every $D$-ball is product-open. Conversely, consider a
basic product neighbourhood of $x$ restricting finitely many coordinates
$n \in F$. For each $n \in F$, choose $r_n > 0$ so that the $d$-ball
$B_d(x_n, r_n)$ lies in the prescribed neighbourhood of $x_n$. If $F$ is
nonempty, choose $\varepsilon > 0$ with $\varepsilon \le 2^{-(n+1)} r_n$ for
all $n \in F$; if $F$ is empty, any $\varepsilon > 0$ works. Whenever
$D(x, y) < \varepsilon$, the inequality
$$
2^{-(n+1)} d(x_n, y_n) \le D(x, y) < \varepsilon
$$
gives $d(x_n, y_n) < r_n$ for every $n \in F$. Thus every basic product
neighbourhood contains a $D$-ball, proving that $D$ induces the product
topology. $\blacksquare$
