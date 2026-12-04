---
name: Non-T₁ biconnected path-connected spaces without a dispersion point are finite
kind: implication
hypotheses: [~t1, biconnected, ~has-dispersion-point, path-connected]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_not_t1_biconnected_not_dispersion_pathConnected
---
## Statement

Every non-[T₁](../properties/t1.md), [biconnected](../properties/biconnected.md),
[path-connected](../properties/path-connected.md) space that
[has no dispersion point](../properties/has-dispersion-point.md) is
[finite](../properties/finite.md).

## Proof

Let $X$ be a non-T₁, biconnected, path-connected space without a dispersion point. Choose distinct
points $a \ne b$ with $b \in \overline{\{a\}}$, so that $\{a, b\}$ is a nondegenerate connected
subset of $X$ and $X \setminus \{a, b\}$ is totally disconnected.

Write $x \sim y$ if $y \in \overline{\{x\}}$ or $x \in \overline{\{y\}}$. We show that every
$x \notin \{a, b\}$ satisfies $x \sim a$ or $x \sim b$. Choose a continuous path
$\gamma : [0, 1] \to X$ from $x$ to $a$, and set
$t_0 = \inf \{t \in [0, 1] : \gamma(t) \in \{a, b\}\}$. For all $t < t_0$ we have
$\gamma(t) \notin \{a, b\}$; since $[0, t_0)$ is connected and $X \setminus \{a, b\}$ is totally
disconnected, $\gamma(t) = x$ for every $t \in [0, t_0)$. If $\gamma(t_0) \in \{a, b\}$, then
$t_0 > 0$ (since $\gamma(0) = x$) and continuity of $\gamma$ at $t_0$ gives
$\gamma(t_0) \in \overline{\{x\}}$, so $x \sim \gamma(t_0)$. Otherwise $\gamma(t_0) \notin \{a, b\}$,
in which case $\gamma([0, t_0]) \subseteq X \setminus \{a, b\}$ is connected and therefore equals
$\{x\}$, so $\gamma(t_0) = x$. By definition of $t_0$, every open neighbourhood of $x = \gamma(t_0)$
contains $\gamma(t)$ for some $t \ge t_0$ with $\gamma(t) \in \{a, b\}$, giving
$x \in \overline{\{a, b\}} = \overline{\{a\}} \cup \overline{\{b\}}$ and hence $x \sim a$ or
$x \sim b$.

The same argument as in the
[locally connected case](not-t1-biconnected-not-dispersion-locally-connected-implies-finite.md) now
forces $X \setminus \{a, b\}$ to contain at most one point, so $|X| \le 3$ and $X$ is finite.
$\blacksquare$
