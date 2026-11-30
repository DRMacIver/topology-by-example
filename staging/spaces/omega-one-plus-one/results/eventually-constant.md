---
name: 'Continuous functions on $\omega_1$ are eventually constant'
status: lean
lean: TopologyByExample.OmegaOnePlusOne.exists_forall_ge_apply_eq
order: 2
---
## Statement

Let $f$ be a continuous map from $\omega_1$ to a metric space, for instance a
continuous real function. Then there is $a < \omega_1$ such that $f(b) = f(a)$ for
every $b \ge a$.

## Proof

Write $d$ for the metric. *Claim: for every $\varepsilon > 0$ there is $a < \omega_1$
with $d(f(b), f(c)) < \varepsilon$ for all $b, c \ge a$.* Suppose not, for some
$\varepsilon > 0$. Then for every $t < \omega_1$ there are $b(t), c(t) \ge t$ with
$d(f(b(t)), f(c(t))) \ge \varepsilon$. Put $t_0 = 0$ and
$t_{n+1} = \max(b(t_n), c(t_n)) + 1$, and write $b_n = b(t_n)$, $c_n = c(t_n)$, so
that $t_n \le b_n < t_{n+1}$ and $t_n \le c_n < t_{n+1}$. The sequence $(t_n)$ is
increasing, and [it has an upper bound](../../omega-one/results/countable-sets-bounded.md),
so it has a least upper bound $l < \omega_1$. It converges to $l$: a neighbourhood of
$l$ contains a set $\{s : \beta < s \le l\}$ with $\beta < l$, or the set
$[0, l]$, and in the first case some $t_n$ exceeds $\beta$, as $l$ is the least upper
bound, and then so do all later terms, all of which are at most $l$. Since
$t_n \le b_n \le t_{n+1}$ and $t_n \le c_n \le t_{n+1}$, the sequences $(b_n)$ and
$(c_n)$ also converge to $l$. By continuity $f(b_n) \to f(l)$ and $f(c_n) \to f(l)$,
so $d(f(b_n), f(c_n)) \to 0$, contradicting $d(f(b_n), f(c_n)) \ge \varepsilon$ for
every $n$.

*The function is eventually constant.* For each $n \ge 1$ choose $a_n$ as in the claim
for $\varepsilon = 1/n$, and let $a$ be the least upper bound of the countable set
$\{a_n\}$, which exists since [countable sets are bounded above](../../omega-one/results/countable-sets-bounded.md).
For $b \ge a$ and every $n$, both $b$ and $a$ are at least $a_n$, so
$d(f(b), f(a)) < 1/n$. Hence $d(f(b), f(a)) = 0$ and $f(b) = f(a)$. $\blacksquare$
