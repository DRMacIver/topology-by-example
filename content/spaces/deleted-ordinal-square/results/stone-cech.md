---
name: The whole ordinal square is the Stone–Čech compactification
status: lean
lean: TopologyByExample.DeletedOrdinalSquare.existsUnique_homeomorph_stoneCech
references:
- source: gillman-jerison
  locator: Problem 8L, p. 128
---
## Statement

There is a unique homeomorphism
$$\beta\Omega \longrightarrow W \times W$$
whose composition with the canonical map $\Omega \to \beta\Omega$ is the inclusion
$\Omega \hookrightarrow W \times W$.

## Proof

The square $W \times W$ is compact and Hausdorff, and $\Omega$ is dense in $W \times W$ because
every basic open neighbourhood $(\alpha, \omega_1] \times (\beta, \omega_1]$ of $(\omega_1, \omega_1)$
contains $(\gamma, \gamma) \in \Omega$ for $\gamma = \max(\alpha, \beta) + 1 < \omega_1$.

Let $Y$ be a compact Hausdorff space and let $f : \Omega \to Y$ be continuous. The map
$\alpha \mapsto f(\alpha, \alpha)$ on $[0, \omega_1)$ has a limit $y \in Y$ as $\alpha$ approaches
$\omega_1$, by the
[extension property of the first uncountable ordinal](../../omega-one-plus-one/results/extension.md).

We show that $f(p) \to y$ as $p \in \Omega$ approaches $(\omega_1, \omega_1)$ in $W \times W$.
Given a neighbourhood $U$ of $y$ in $Y$, choose an open neighbourhood $V \subseteq U$ of $y$.
Because $Y$ is compact Hausdorff and hence completely regular, there is a continuous function
$g : Y \to I$ with $g(y) = 0$ and $g = 1$ on $Y \setminus V$. By
[constancy near the missing corner](tail-constancy.md), there is $\alpha < \omega_1$ such that
$g \circ f$ is constant on $T_\alpha = \{(u, v) \in \Omega : u, v \ge \alpha\}$. Since
$g(f(\beta, \beta)) \to g(y) = 0$ as $\beta \to \omega_1$, this constant value must be $0$. Thus
$g(f(p)) = 0$ and hence $f(p) \in V \subseteq U$ for all $p \in T_\alpha$, which contains the
trace on $\Omega$ of the neighbourhood $(\alpha, \omega_1] \times (\alpha, \omega_1]$ of
$(\omega_1, \omega_1)$.

Since $\Omega$ is open in $W \times W$, assigning value $y$ at $(\omega_1, \omega_1)$ extends $f$
continuously to $W \times W$.
The extension is unique because $\Omega$ is dense in $W \times W$ and $Y$ is Hausdorff. Applying
this universal property to the canonical map $\Omega \to \beta\Omega$ and invoking the
[uniqueness of the Stone–Čech compactification](../../../theorems/stone-cech-compactification-unique.md)
yields the unique homeomorphism $\beta\Omega \to W \times W$ respecting the inclusion of $\Omega$.
$\blacksquare$
