---
name: Scattered subspaces of metric spaces are G-delta sets
kind: general
concerns: {properties: [scattered, metrizable]}
status: lean
lean: TopologyByExample.isGδ_of_scatteredSpace
---
## Statement

Let $A$ be a [scattered](../properties/scattered.md) subspace of a metric space
$Y$. Then $A$ is a $G_\delta$ subset of $Y$, meaning a countable intersection of
open subsets of $Y$.

## Proof

*Isolating neighbourhoods.* Define subsets of $A$ by transfinite recursion:
$A_0 = A$, let $A_{\alpha+1}$ be the set of non-isolated points of $A_\alpha$,
and put $A_\lambda = \bigcap_{\alpha < \lambda} A_\alpha$ at a limit ordinal
$\lambda$. This decreasing sequence stabilises: otherwise its strict decreases
would supply more distinct points than $A$ has. A nonempty stable set would
have no isolated point, contrary to scatteredness, so some stage is empty. Each
$x \in A$ therefore belongs to $A_{\rho(x)} \setminus A_{\rho(x)+1}$ for a
unique ordinal $\rho(x)$ (the least ordinal $\alpha$ with $x \notin A_\alpha$
cannot be a limit ordinal). Choose $\varepsilon_x > 0$ so that
$$
B_Y(x, \varepsilon_x) \cap A_{\rho(x)} = \{x\}.
$$
Consequently, if $y \in A$, $y \ne x$, and $d(y, x) < \varepsilon_x$, then
$\rho(y) < \rho(x)$: otherwise $\rho(y) \ge \rho(x)$ would place $y$ in
$A_{\rho(y)} \subseteq A_{\rho(x)}$, contradicting
$B_Y(x, \varepsilon_x) \cap A_{\rho(x)} = \{x\}$.

*The open sets.* For each $n \in \mathbb{N}$, put
$$
U_n = \bigcup_{x \in A} B_Y\!\left(x, \min\left\{\varepsilon_x, \frac{1}{n + 1}\right\}\right).
$$
Every $U_n$ is open in $Y$ and contains $A$. Suppose for contradiction that
there exists $z \in \bigcap_{n \in \mathbb{N}} U_n \setminus A$. Since
$z \in U_0$, the set $\{x \in A : d(z, x) < \varepsilon_x\}$ is nonempty;
choose $x$ in this set whose ordinal rank $\rho(x)$ is least. Because
$d(z, x) < \varepsilon_x$ and $z \notin A$ (so $d(z, x) > 0$), we may choose
$n \in \mathbb{N}$ such that
$$
\frac{1}{n + 1} < \min\{\varepsilon_x - d(z, x),\ d(z, x)\}.
$$
Since $z \in U_n$, some $y \in A$ satisfies
$d(z, y) < \min\{\varepsilon_y, 1/(n + 1)\}$. Then
$d(z, y) < 1/(n + 1) < d(z, x)$, so $y \ne x$, and by the triangle inequality
$d(y, x) \le d(y, z) + d(z, x) < 1/(n + 1) + d(z, x) < \varepsilon_x$. Thus
$\rho(y) < \rho(x)$, contradicting the minimality of $\rho(x)$ because
$d(z, y) < \varepsilon_y$. Hence $A = \bigcap_{n \in \mathbb{N}} U_n$.
$\blacksquare$
