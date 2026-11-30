---
name: A countable power is ultraconnected iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: ultraconnected
status: lean
lean: TopologyByExample.ultraconnectedSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [ultraconnected](../properties/ultraconnected.md) if and only if $X$ is ultraconnected.

## Proof

*If $X$ is ultraconnected.* Let $x, y \in X^{\mathbb{N}}$. For each $n$ choose $z_n$ in the closures of $\{x_n\}$ and of $\{y_n\}$, and let $z = (z_n)$. Then $z$ lies in the closure of $\{x\}$: a basic open set $\prod_n U_n$ containing $z$ has $z_n \in U_n$, hence $x_n \in U_n$, for every $n$, so it contains $x$. Likewise $z$ lies in the closure of $\{y\}$.

*If $X^{\mathbb{N}}$ is ultraconnected.* Let $a, b \in X$, and let $\bar{a}$ and $\bar{b}$ be the constant sequences with values $a$ and $b$. Their closures have a common point $z$. The first projection $\pi_0$ is continuous, so it maps the closure of $\{\bar{a}\}$ into the closure of $\{a\}$, and likewise for $b$. So $z_0$ lies in the closures of $\{a\}$ and of $\{b\}$. $\blacksquare$
