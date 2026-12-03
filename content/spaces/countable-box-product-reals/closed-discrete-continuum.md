---
value: true
status: lean
lean: TopologyByExample.BoxRealPower.closedDiscreteContinuum
---
## Proof

For each $r \in \mathbb{R}$, let $x_r \in X$ be the sequence $x_r(n) = nr$, and set
$D = \{x_r : r \in \mathbb{R}\}$. Since every coordinate projection $x \mapsto x(n)$ is continuous
in the box topology and $\mathbb{R}$ is Hausdorff, each set $\{x \in X : x(n) = n x(1)\}$ is closed
in $X$; their intersection is $D$, so $D$ is closed.

For each $r \in \mathbb{R}$, the open box $B_r = \prod_{n \in \mathbb{N}} (nr - 1, nr + 1)$
contains $x_r$. If $x_s \in B_r$, then $|n(s - r)| < 1$ for all $n \in \mathbb{N}$, forcing $s = r$.
Thus $B_r \cap D = \{x_r\}$, so $D$ is discrete. Finally, $r = x_r(1)$ uniquely recovers $r$ from
$x_r$, so $|D| = |\mathbb{R}| = \mathfrak{c}$. $\blacksquare$
