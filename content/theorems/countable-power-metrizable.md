---
name: A countable power is metrizable iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: metrizable
status: lean
lean: TopologyByExample.metrizableSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [metrizable](../properties/metrizable.md) if and only if $X$
is metrizable.

## Proof

*If $X$ is metrizable.* Let $d$ be a metric inducing the topology of $X$, and let
$\rho(u, v) = \min(d(u, v), 1)$. Then $\rho$ is a metric: it is symmetric, it
vanishes exactly on the diagonal, and if $d(u, w) \ge 1$ or $d(w, v) \ge 1$ then
$\rho(u, v) \le 1 \le \rho(u, w) + \rho(w, v)$, while otherwise
$\rho(u, v) \le d(u, v) \le d(u, w) + d(w, v) = \rho(u, w) + \rho(w, v)$. Its
balls of radius $r \le 1$ are those of $d$, so $\rho$ also induces the topology
of $X$. For $x = (x_n)$ and $y = (y_n)$ in $X^{\mathbb{N}}$ put
$$D(x, y) = \sum_{n \in \mathbb{N}} 2^{-n} \rho(x_n, y_n),$$
a convergent series with sum at most $2$. Then $D$ is symmetric, $D(x, y) = 0$
exactly when $x_n = y_n$ for every $n$, that is when $x = y$, and the triangle
inequality for $D$ follows by adding those for $\rho$ term by term. So $D$ is a
metric on $X^{\mathbb{N}}$. We show that it induces the product topology.

*Every $D$-ball contains a basic open set around its centre.* Let $x \in
X^{\mathbb{N}}$ and $\varepsilon > 0$. Choose $m$ with $2^{-m} < \varepsilon / 2$,
and let $W$ be the set of $y$ with $\rho(x_n, y_n) < \varepsilon / 4$ for
$n \le m$, a basic open set containing $x$. For $y \in W$,
$$D(x, y) < \sum_{n \le m} 2^{-n} \frac{\varepsilon}{4} + \sum_{n > m} 2^{-n}
< \frac{\varepsilon}{2} + 2^{-m} < \varepsilon.$$

*Every basic open set contains a $D$-ball around each of its points.* Let
$x \in \prod_n U_n$, with each $U_n$ open in $X$ and $U_n = X$ for $n > m$.
For $n \le m$ choose $r_n > 0$ with $\{v : \rho(x_n, v) < r_n\} \subseteq U_n$, and
let $\delta = \min_{n \le m} 2^{-n} r_n$. If $D(x, y) < \delta$, then for
$n \le m$ we have $2^{-n} \rho(x_n, y_n) \le D(x, y) < 2^{-n} r_n$, so
$y_n \in U_n$; hence $y \in \prod_n U_n$.

So the open sets of $D$ are exactly the open sets of the product topology, and
$X^{\mathbb{N}}$ is metrizable.

*If $X^{\mathbb{N}}$ is metrizable.* The space $X$ is homeomorphic to the
subspace of constant sequences of $X^{\mathbb{N}}$, by the theorem that
[a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md).
A subspace of a metrizable space is metrizable, by the restriction of the metric,
since the balls of the restricted metric are the traces of the balls of the
whole space. So $X$ is metrizable. $\blacksquare$
