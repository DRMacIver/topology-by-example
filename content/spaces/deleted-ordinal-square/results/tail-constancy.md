---
name: Continuous metric-valued maps are constant near the missing corner
status: lean
lean: TopologyByExample.DeletedOrdinalSquare.exists_forall_tail_eq
references:
- source: gillman-jerison
  locator: Problem 8L, p. 128
---
## Statement

If $Y$ is a metric space and $f : \Omega \to Y$ is continuous, then there is a countable ordinal
$\alpha < \omega_1$ such that
$$f(x, y) = f(\alpha, \alpha)$$
whenever $(x, y) \in \Omega$ and $x, y \ge \alpha$.

## Proof

Let $d$ be the metric on $Y$.

*Small oscillation on an interior quadrant.* Fix $\varepsilon > 0$. We claim that there is
$\alpha < \omega_1$ such that $d(f(p), f(q)) < \varepsilon$ for all
$p, q \in [\alpha, \omega_1) \times [\alpha, \omega_1)$. Suppose not. Define a strictly
increasing sequence $(\alpha_n)_{n \in \mathbb{N}}$ of countable ordinals and sequences of points
$p_n, q_n \in [\alpha_n, \omega_1) \times [\alpha_n, \omega_1)$ recursively as follows: set
$\alpha_0 = 0$; given $\alpha_n < \omega_1$, pick $p_n, q_n \in [\alpha_n, \omega_1) \times [\alpha_n, \omega_1)$
with $d(f(p_n), f(q_n)) \ge \varepsilon$, and choose a countable ordinal $\alpha_{n + 1}$ strictly
greater than $\alpha_n$ and all coordinates of $p_n$ and $q_n$. The supremum
$\lambda = \sup_{n \in \mathbb{N}} \alpha_n$ is a countable ordinal, since
[countable sets of countable ordinals are bounded](../../omega-one/results/countable-sets-bounded.md).
For every $n$, both coordinates of $p_n$ and $q_n$ lie in $[\alpha_n, \alpha_{n + 1})$, so both
$(p_n)$ and $(q_n)$ converge to $(\lambda, \lambda)$ in $\Omega$. Continuity of $f$ at
$(\lambda, \lambda)$ implies $d(f(p_n), f(q_n)) \to 0$, contradicting
$d(f(p_n), f(q_n)) \ge \varepsilon$.

*Constancy on an interior quadrant.* Apply the claim with $\varepsilon = 1/(n + 1)$ for each
$n \in \mathbb{N}$ to obtain thresholds $\beta_n < \omega_1$, and choose a countable ordinal
$\alpha < \omega_1$ with $\alpha \ge \beta_n$ for all $n \in \mathbb{N}$. Then for any
$p, q \in [\alpha, \omega_1) \times [\alpha, \omega_1)$, we have $d(f(p), f(q)) < 1/(n + 1)$ for
all $n \in \mathbb{N}$, so $f(p) = f(q)$. In particular, $f(x, y) = f(\alpha, \alpha)$ for all
$x, y \in [\alpha, \omega_1)$.

*Extension to the edges.* Fix $x \in [\alpha, \omega_1)$. Every basic neighbourhood of
$(x, \omega_1)$ in $\Omega$ contains $\{x\} \times (\gamma, \omega_1]$ for some $\gamma < \omega_1$,
and hence contains $(x, y)$ with $y = \max(\alpha, \gamma + 1) < \omega_1$, where
$f(x, y) = f(\alpha, \alpha)$. Because $f$ is continuous and $Y$ is Hausdorff, it follows that
$f(x, \omega_1) = f(\alpha, \alpha)$. Exchanging the roles of the first and second coordinates
gives $f(\omega_1, y) = f(\alpha, \alpha)$ for all $y \in [\alpha, \omega_1)$. Since
$(\omega_1, \omega_1) \notin \Omega$, this covers every $(x, y) \in \Omega$ with
$x, y \ge \alpha$. $\blacksquare$
