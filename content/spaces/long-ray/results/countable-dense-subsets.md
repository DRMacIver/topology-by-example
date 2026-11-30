---
name: Closed intervals have countable dense subsets
status: lean
lean: TopologyByExample.LongRay.exists_countable_dense
order: 2
---
## Statement

For all $p, q \in L$ there is a countable set $D \subseteq L$ such that whenever $p \le x < y \le q$,
some element of $D$ lies strictly between $x$ and $y$.

## Proof

Let $q = (\mu, v)$ and $\alpha = \mu + 1$, so that $y \le q$ implies $y < (\alpha, 0)$. Let $D$ be the
set of points $(\beta, r)$ with $\beta < \alpha$ and $r$ rational. It is countable, since
[the set of ordinals below $\alpha$ is countable](../../omega-one/results/initial-segments-countable.md)
and so is $\mathbb{Q}$.

Let $x = (\beta, s) < y = (\gamma, t) \le q$. If $\beta < \gamma$, choose a rational $r$ with
$s < r < 1$; then $x < (\beta, r) < y$, and $\beta < \gamma \le \mu < \alpha$. If $\beta = \gamma$, then
$s < t$; choose a rational $r$ with $s < r < t$; then $x < (\beta, r) < y$, and $\beta \le \mu < \alpha$.
In both cases $(\beta, r) \in D$. $\blacksquare$
