---
name: Alexandrov spaces are locally path connected
kind: implication
hypotheses: [alexandrov]
conclusion: locally-path-connected
status: lean
lean: instance
cross_ids:
  pi-base: [T000848, T000857, T000869, T000854]
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $X$ be Alexandrov, $x \in X$, and let $U_x$ be the intersection of all open
sets containing $x$, which is open. Since $U_x$ lies in every neighbourhood of
$x$, it suffices to show that $U_x$ is path connected. Let $y \in U_x$. Every
open set containing $x$ contains $U_x$, hence $y$, so $x \in \overline{\{y\}}$.
Define $\gamma : [0, 1] \to U_x$ by $\gamma(t) = y$ for
$t < 1$ and $\gamma(1) = x$. If $W$ is open, then $\gamma^{-1}(W)$ is $[0, 1]$ if
$x \in W$ (since then $y \in W$), $[0, 1)$ if $y \in W$ and $x \notin W$, and
empty otherwise; each is open in $[0, 1]$. So $\gamma$ is a path in $U_x$ from $y$
to $x$, and any two points of $U_x$ are joined through $x$. $\blacksquare$
