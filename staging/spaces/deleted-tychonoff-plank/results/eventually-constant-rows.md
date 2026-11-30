---
name: Continuous maps are eventually constant along the rows
status: lean
lean: TopologyByExample.DeletedTychonoffPlank.exists_forall_apply_eq
order: 2
---
## Statement

Let $f$ be a continuous map from $D$ to a metric space. Then there is a countable ordinal $c$
such that $f(x, k) = f(c, k)$ for every point $(x, k)$ of $D$ with $x \ge c$ (including
$x = \omega_1$).

## Proof

*The rows over the countable ordinals.* For each natural number $n$, the map
$x \mapsto f(x, n)$ on $\omega_1$ is continuous, so, as
[continuous maps on $\omega_1$ into a metric space are eventually constant](../../omega-one/results/eventually-constant.md),
there is a countable ordinal $a_n$ with $f(x, n) = f(a_n, n)$ for every countable $x \ge a_n$. The
set $\{a_n : n \in \mathbb{N}\}$ is countable, so
[it has an upper bound in $\omega_1$](../../omega-one/results/countable-sets-bounded.md); let $c$ be
one. Then for every natural number $n$ and every countable ordinal $x \ge c$ we have
$f(x, n) = f(a_n, n) = f(c, n)$.

*The top edge.* Let $x \ge c$ be a countable ordinal. The map $k \mapsto f(x, k)$ on $[0, \omega]$
is continuous and the natural numbers converge to $\omega$, so $f(x, \omega)$ is the limit of the
sequence $f(x, n)$. That sequence is the sequence $f(c, n)$, whose limit is $f(c, \omega)$. Limits
in a metric space are unique, so $f(x, \omega) = f(c, \omega)$.

*The right edge.* Let $n$ be a natural number and suppose that $f(\omega_1, n) \ne f(c, n)$. The
map $s \mapsto f(s, n)$ on $[0, \omega_1]$ is continuous, so the set of $s$ with
$f(s, n) \ne f(c, n)$ is an open set containing $\omega_1$. Since
[$[0, \omega_1]$ carries the order topology](../../omega-one-plus-one/results/ordinal-space.md), it
contains every countable ordinal above some $b < \omega_1$, among them $\max(b, c) + 1$. But
$\max(b, c) + 1 \ge c$, so $f(\max(b, c) + 1, n) = f(c, n)$, a contradiction. Hence
$f(\omega_1, n) = f(c, n)$.

These three cases cover every point $(x, k)$ of $D$ with $x \ge c$, since the corner is not in
$D$. $\blacksquare$
